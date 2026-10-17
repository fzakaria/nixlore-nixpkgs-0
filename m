From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl2-compat: explicitly configure value of x11 support
Date: Sat, 17 Oct 2026 19:04:57 +0000
Message-ID: <575358.patch.a8687be54906@nixpkgs.nixlore.dev>
In-Reply-To: <575358@nixpkgs.nixlore.dev>
References: <575358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575358/commits/a8687be5490637d21fe85fc262fa963625e18991
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the build relied on the cmake-build's platform based default.
This would mean that setting x11Support=false didn't properly work on
Linux.
---
 pkgs/by-name/sd/sdl2-compat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 84582b5ad987..4e202cc5c906 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDL2COMPAT_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (lib.makeLibraryPath [ sdl3' ]))
     (lib.cmakeFeature "CMAKE_BUILD_RPATH" (lib.makeLibraryPath [ sdl3' ]))
+    (lib.cmakeBool "SDL2COMPAT_X11" x11Support)
   ];
 
   # skip timing-based tests as those are flaky
