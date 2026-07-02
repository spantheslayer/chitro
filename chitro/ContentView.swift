//
//  ContentView.swift
//  chitro
//
//  Created by abacus on 02/07/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                OnboardingBackground()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()
                
                CameraOverlay()
                
                VStack(alignment: .leading, spacing: 0) {
                    Spacer()
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("A QUIET PLACE FOR PHOTOS")
                            .font(.system(size: 11, weight: .medium, design: .monospaced))
                            .tracking(5)
                            .foregroundStyle(Color.chitroCoral)
                            .lineLimit(1)
                        
                        Text("develop\nyour eye.")
                            .font(.system(size: 52, weight: .semibold, design: .rounded))
                            .lineSpacing(-8)
                            .minimumScaleFactor(0.85)
                            .foregroundStyle(.white)
                        
                        VStack(spacing: 12) {
                            AuthButton(title: "continue with apple", icon: .apple) {
                                // TODO: Connect Apple sign-in.
                            }
                            
                            AuthButton(title: "continue with google", icon: .google) {
                                // TODO: Connect Google sign-in.
                            }
                        }
                        .padding(.top, 18)
                        
                        Text("by continuing you agree to our terms & privacy")
                            .font(.system(size: 9, weight: .regular, design: .monospaced))
                            .tracking(1.2)
                            .foregroundStyle(.white.opacity(0.5))
                            .minimumScaleFactor(0.65)
                            .allowsTightening(true)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.top, 14)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                .padding(.horizontal, 36)
                .padding(.bottom, 72)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .ignoresSafeArea()
        .preferredColorScheme(.dark)
    }
}

private struct OnboardingBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.06, green: 0.07, blue: 0.09),
                    Color(red: 0.13, green: 0.15, blue: 0.20),
                    Color.black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            
            Image("OnboardingBackground")
                .resizable()
                .scaledToFill()
                .overlay {
                    LinearGradient(
                        colors: [
                            .black.opacity(0.05),
                            .black.opacity(0.2),
                            .black.opacity(0.75),
                            .black.opacity(0.92)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                }
        }
        .ignoresSafeArea()
    }
}

private struct CameraOverlay: View {
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                viewfinderCorners(in: proxy.size)
                
                VStack {
                    HStack(alignment: .top) {
                        Text("● REC")
                            .foregroundStyle(Color.chitroCoral)
                        
                        Spacer()
                        
                        HStack(spacing: 22) {
                            Text("f2.8")
                            Text("1/500")
                            Text("ISO200")
                        }
                    }
                    .font(.system(size: 11, weight: .medium, design: .monospaced))
                    .tracking(3)
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal, 32)
                    .padding(.top, 62)
                    
                    Spacer()
                }
                
                Crosshair()
                    .stroke(.white.opacity(0.45), lineWidth: 1)
                    .frame(width: 36, height: 36)
                    .position(x: proxy.size.width * 0.54, y: proxy.size.height * 0.41)
            }
        }
        .allowsHitTesting(false)
    }
    
    private func viewfinderCorners(in size: CGSize) -> some View {
        Path { path in
            let inset: CGFloat = 24
            let top: CGFloat = 58
            let bottom: CGFloat = size.height - 270
            let width = size.width - (inset * 2)
            let length: CGFloat = 18
            
            path.move(to: CGPoint(x: inset, y: top + length))
            path.addLine(to: CGPoint(x: inset, y: top))
            path.addLine(to: CGPoint(x: inset + length, y: top))
            
            path.move(to: CGPoint(x: inset + width - length, y: top))
            path.addLine(to: CGPoint(x: inset + width, y: top))
            path.addLine(to: CGPoint(x: inset + width, y: top + length))
            
            path.move(to: CGPoint(x: inset, y: bottom - length))
            path.addLine(to: CGPoint(x: inset, y: bottom))
            path.addLine(to: CGPoint(x: inset + length, y: bottom))
            
            path.move(to: CGPoint(x: inset + width - length, y: bottom))
            path.addLine(to: CGPoint(x: inset + width, y: bottom))
            path.addLine(to: CGPoint(x: inset + width, y: bottom - length))
        }
        .stroke(.white.opacity(0.55), lineWidth: 1)
    }
}

private struct Crosshair: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.midX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.midY - 5))
            
            path.move(to: CGPoint(x: rect.midX, y: rect.midY + 5))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
            
            path.move(to: CGPoint(x: rect.minX, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.midX - 5, y: rect.midY))
            
            path.move(to: CGPoint(x: rect.midX + 5, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        }
    }
}

private struct AuthButton: View {
    enum Icon {
        case apple
        case google
    }
    
    let title: String
    let icon: Icon
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                switch icon {
                case .apple:
                    Image(systemName: "apple.logo")
                        .font(.system(size: 18, weight: .semibold))
                case .google:
                    Image("GoogleLogo")
                        .resizable()
                        .renderingMode(.original)
                        .scaledToFit()
                        .frame(width: 14, height: 14)
                }
                
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .tracking(1)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 58)
        }
        .buttonStyle(.plain)
        .foregroundStyle(icon == .apple ? Color.black : Color.white)
        .background(icon == .apple ? Color.chitroPaper : Color.black.opacity(0.28))
        .overlay {
            Rectangle()
                .stroke(.white.opacity(icon == .apple ? 0 : 0.18), lineWidth: 1)
        }
    }
}

private extension Color {
    static let chitroCoral = Color(red: 0.92, green: 0.36, blue: 0.34)
    static let chitroPaper = Color(red: 0.94, green: 0.92, blue: 0.89)
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
