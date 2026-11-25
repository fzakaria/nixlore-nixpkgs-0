From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: make the desktop terminal optional for static builds
Date: Wed, 25 Nov 2026 01:54:13 +0000
Message-ID: <592781.patch.f3a698d561bf@nixpkgs.nixlore.dev>
In-Reply-To: <592781@nixpkgs.nixlore.dev>
References: <592781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592781/commits/f3a698d561bf36b99062b93fdece50076e76b92b
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-astra)
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 24 +++++++++-----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index abcc2f0fde3f..9b99ae92a66f 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -19,6 +19,7 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
+  withTerminal ? !stdenv.hostPlatform.isStatic,
   withWebServer ? true,
 }:
 
@@ -34,19 +35,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-JpSNWC6jHahirUmnWRZKiVRonFjjIZx9j0V//6t1+iM=";
   };
 
-  # Remove the `vendored_curl` feature in order to link against the libcurl from nixpkgs instead of
-  # the vendored one
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail ', "vendored_curl"' ""
-  ''
-  + lib.optionalString (!withWebServer) ''
-    substituteInPlace Cargo.toml \
-      --replace-fail ', "web_server_capability"' ""
-  '';
-
   cargoHash = "sha256-i3Vh7w9YeGUkGIsbqA2UIiLtMqsSC+/ehdSDIfTckM8=";
 
+  # Omit vendored_curl to link against libcurl from nixpkgs.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "plugins_from_target"
+  ]
+  ++ lib.optional withTerminal "terminal"
+  ++ lib.optional withWebServer "web_server_capability";
+
   env.LIBSSH2_SYS_USE_PKG_CONFIG = 1;
   env.OPENSSL_NO_VENDOR = 1;
 
@@ -82,7 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
+    lib.optionalString (withTerminal && stdenv.hostPlatform.isLinux) ''
       install -Dm644 assets/dev.zellij.Zellij.desktop -t $out/share/applications
       install -Dm644 assets/dev.zellij.Zellij.metainfo.xml -t $out/share/metainfo
 
@@ -98,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh <($out/bin/zellij setup --generate-completion zsh)
     '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+  postFixup = lib.optionalString (withTerminal && stdenv.hostPlatform.isLinux) ''
     # winit/glutin and system font discovery load these libraries with dlopen.
     patchelf --add-rpath ${
       lib.makeLibraryPath [
