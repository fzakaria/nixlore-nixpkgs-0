From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impactor: fix darwin build
Date: Sat, 14 Nov 2026 23:15:31 +0000
Message-ID: <588389.patch.dbbb87d2502f@nixpkgs.nixlore.dev>
In-Reply-To: <588389@nixpkgs.nixlore.dev>
References: <588389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588389/commits/dbbb87d2502f850644e9b185132c9bb75ca3b8c2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/im/impactor/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
index d46c4a38cf1f..ffabe51fef65 100644
--- a/pkgs/by-name/im/impactor/package.nix
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -9,6 +9,8 @@
   libappindicator,
   glib,
   autoPatchelfHook,
+  re-plistbuddy,
+  zstd,
 }:
 let
   cargoFlags = [
@@ -33,12 +35,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-QKvimqfNK9M2FV5ddVhjow0go/NxrQRuHpDYt7UG5zI=";
   doCheck = true;
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    re-plistbuddy
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib
     libappindicator
     libayatana-appindicator
@@ -68,8 +78,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         chmod +x dist/Impactor.app/Contents/MacOS/Impactor
         strip dist/Impactor.app/Contents/MacOS/Impactor
 
-        /usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
-        /usr/libexec/PlistBuddy -c "Set :CFBundleVersion ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
+        PlistBuddy -c "Set :CFBundleShortVersionString ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
+        PlistBuddy -c "Set :CFBundleVersion ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
 
         mkdir -p $out/Applications
         cp -R dist/Impactor.app $out/Applications/Impactor.app
