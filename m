From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gyroflow: modernize package; issue breaking reproducibility
Date: Sun, 02 Aug 2026 14:24:19 +0000
Message-ID: <548433.patch.dbe4da4d4b8f@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433/commits/dbe4da4d4b8f0ecb67535a3c3f2e0d504393a52b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 29 +++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 11af31b198ca..be5401d80fa2 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -17,8 +17,10 @@
   libicns,
   libxml2,
   mdk-sdk,
+  nix-update-script,
   ocl-icd,
   opencv,
+  versionCheckHook,
   zlib,
 }:
 let
@@ -29,19 +31,22 @@ let
     hash = "sha256-W5E2aXt13fnNogll8X54a2yFMOPVkQn4dQUGlgLn9nY=";
   };
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gyroflow";
   version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "gyroflow";
     repo = "gyroflow";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ncGbM8wIwnyLHp+oArgDnKCCGIeywdH7YGZPgRBLiJM=";
   };
 
   cargoHash = "sha256-9UamQxrKVMSivhZ/cvRRCliaf3eFeHg5XPPtuaRKrg0=";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     clang
     pkg-config
@@ -80,6 +85,10 @@ rustPlatform.buildRustPackage rec {
 
     substituteInPlace build.rs \
       --replace-fail 'println!("cargo:rustc-link-lib=static:+whole-archive=z")' ""
+
+    # Breaks reproducibility with build time embedded in the binary
+    substituteInPlace build.rs \
+      --replace-fail 'println!("cargo:rustc-env=BUILD_TIME={}", (time.as_secs() - 1642516578) / 600);' ""
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace build.rs \
@@ -134,17 +143,16 @@ rustPlatform.buildRustPackage rec {
   # For qml-video-rs. It concatenates "lib/" to this value so it needs a trailing "/":
   env.MDK_SDK = "${mdk-sdk}/";
 
-  preCheck = ''
-    # qml-video-rs/build.rs wants to overwrite it:
-    find target -name libmdk.so.0 -exec chmod +w {} \;
-  '';
-
   doCheck = false; # No tests.
 
   # mdk-sdk license key is hardcoded to 'gyroflow' process name, wrapQt changes it,
   # which breaks the license check and throws a QR code
   dontWrapQtApps = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   postInstall =
     if stdenv.hostPlatform.isDarwin then
       ''
@@ -207,7 +215,7 @@ rustPlatform.buildRustPackage rec {
       name = "gyroflow";
       desktopName = "Gyroflow";
       genericName = "Video stabilization using gyroscope data";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       icon = "gyroflow";
       exec = "gyroflow-open %u";
       terminal = false;
@@ -224,9 +232,12 @@ rustPlatform.buildRustPackage rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Advanced gyro-based video stabilization tool";
     homepage = "https://gyroflow.xyz";
+    mainProgram = "gyroflow";
     license = with lib.licenses; [
       gpl3Plus
       cc0
@@ -240,4 +251,4 @@ rustPlatform.buildRustPackage rec {
       "x86_64-linux"
     ];
   };
-}
+})
