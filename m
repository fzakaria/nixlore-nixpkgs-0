From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: add libSDL2 and libudev to library path for lighthouse driver
Date: Sat, 11 Apr 2026 20:58:36 +0000
Message-ID: <509084.patch.a4cbc8345087@nixpkgs.nixlore.dev>
In-Reply-To: <509084@nixpkgs.nixlore.dev>
References: <509084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509084/commits/a4cbc83450874fe8c1dd48065cc7a4ec15e0d8fc
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 283236222890..6f67b7f4f269 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -41,6 +41,7 @@
   pkg-config,
   python3,
   qt6,
+  sdl2-compat,
   shaderc,
   systemd,
   udev,
@@ -180,6 +181,13 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   preFixup = lib.optional (!clientLibOnly) ''
+    wrapProgram "$out/bin/wivrn-server" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          sdl2-compat
+          udev
+        ]
+      }
     wrapQtApp "$out/bin/wivrn-dashboard" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]} \
       --prefix PATH : ${lib.makeBinPath [ android-tools ]}
