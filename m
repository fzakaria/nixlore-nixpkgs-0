From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/76] gitcomet: clean up expression and add longDescription
Date: Thu, 27 Aug 2026 19:20:24 +0000
Message-ID: <557137.patch.fc632e4800e1@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/fc632e4800e143d1a573387839676ffbfd93e391
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitcomet/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
index 656d9c6053e3..858a77a14747 100644
--- a/pkgs/by-name/gi/gitcomet/package.nix
+++ b/pkgs/by-name/gi/gitcomet/package.nix
@@ -14,8 +14,9 @@
   wayland,
   git,
   xdg-utils,
-  makeWrapper,
+  makeBinaryWrapper,
   writableTmpDirAsHomeHook,
+  testers,
   versionCheckHook,
   nix-update-script,
 }:
@@ -34,8 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
 
-  cargoDepsName = finalAttrs.pname;
-
+  # Disable upstream's rustflags overrides to avoid linker and CPU target issues
   postPatch = ''
     rm .cargo/config.toml
   '';
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     desktop-file-utils
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -114,16 +114,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex=^v([0-9]+[.][0-9]+[.][0-9]+)$"
-    ];
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([0-9]+[.][0-9]+[.][0-9]+)$"
+        "--use-github-releases"
+      ];
+    };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
     description = "Fast, resource-efficient Git GUI written in Rust";
+    longDescription = ''
+      GitComet is a Git graphical client built with Rust and the gpui
+      toolkit, using gix as its Git implementation.
+    '';
     homepage = "https://gitcomet.dev";
     changelog = "https://github.com/Auto-Explore/GitComet/releases/tag/v${finalAttrs.version}";
+    # ofl covers the bundled font assets.
     license = with lib.licenses; [
       agpl3Only
       ofl
