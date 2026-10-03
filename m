From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yacreader: remove the PipeWire library path workaround
Date: Sat, 03 Oct 2026 14:39:34 +0000
Message-ID: <569859.patch.a3490e23a9b4@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859/commits/a3490e23a9b4a299ba49d271511855339cf8c602
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtMultimedia now resolves its PipeWire library directly. Remove the duplicate application wrapper provision while retaining unrelated runtime paths.
---
 pkgs/by-name/ya/yacreader/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ya/yacreader/package.nix b/pkgs/by-name/ya/yacreader/package.nix
index 60f758f726c2..e78519677e1e 100644
--- a/pkgs/by-name/ya/yacreader/package.nix
+++ b/pkgs/by-name/ya/yacreader/package.nix
@@ -13,7 +13,6 @@
   xz,
   libwebp,
   qtwebapp,
-  pipewire,
   qt6Packages,
   onlyServer ? false,
 }:
@@ -41,15 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf third_party/QtWebApp
   '';
 
-  # Pipewire is dlopen'd, so we must tell it where to look
-  # So is qtwebapp on macOS
-  preConfigure =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      qtWrapperArgs+=("--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ pipewire ]}")
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      qtWrapperArgs+=("--prefix" "DYLD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ qtwebapp ]}")
-    '';
+  # qtwebapp is dlopen'd on macOS.
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    qtWrapperArgs+=("--prefix" "DYLD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ qtwebapp ]}")
+  '';
 
   strictDeps = true;
   __structuredAttrs = true;
