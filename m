From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deltachat-tauri: 2.59.0 -> 2.59.0-unstable-2026-08-15
Date: Tue, 25 Aug 2026 00:11:19 +0000
Message-ID: <556259.patch.5c798ee583ac@nixpkgs.nixlore.dev>
In-Reply-To: <556259@nixpkgs.nixlore.dev>
References: <556259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556259/commits/5c798ee583ac1d435b9d03c79e60912b7ac11d0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deltachat-desktop/package.nix |  2 --
 pkgs/by-name/de/deltachat-tauri/package.nix   | 36 ++++++++++---------
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 274ef0faf047..700aca6a4c5e 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -4,7 +4,6 @@
   electron_42,
   fetchFromGitHub,
   deltachat-rpc-server,
-  deltachat-tauri,
   makeDesktopItem,
   makeWrapper,
   nodejs,
@@ -150,7 +149,6 @@ stdenv.mkDerivation (finalAttrs: {
     version = testers.testVersion {
       package = deltachat-desktop;
     };
-    inherit deltachat-tauri;
   };
 
   meta = {
diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
index 17ac129b8ef8..06ddc1f521f6 100644
--- a/pkgs/by-name/de/deltachat-tauri/package.nix
+++ b/pkgs/by-name/de/deltachat-tauri/package.nix
@@ -2,13 +2,11 @@
   apple-sdk_14,
   cargo-tauri,
   darwin,
-  deltachat-desktop,
   fetchFromGitHub,
   fetchPnpmDeps,
   gst_all_1,
   lib,
   libayatana-appindicator,
-  makeWrapper,
   nodejs,
   openssl,
   perl,
@@ -18,7 +16,6 @@
   python3,
   rustPlatform,
   stdenv,
-  versionCheckHook,
   webkitgtk_4_1,
   wrapGAppsHook4,
 }:
@@ -28,15 +25,26 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deltachat-tauri";
-  inherit (deltachat-desktop)
-    version
-    src
-    pnpmDeps
-    ;
+  version = "2.59.0-unstable-2026-08-15";
   __structuredAttrs = true;
 
+  src = fetchFromGitHub {
+    owner = "deltachat";
+    repo = "deltachat-tauri";
+    rev = "ea854b4799578d7291e4dc9d6b76ddb5a001d2f0";
+    fetchSubmodules = true;
+    hash = "sha256-EdtSrr/5QKzBFhocCdFyAUFYHhuQUEUzMyw/fjgsIIg=";
+  };
+
   cargoHash = "sha256-Z3uZ+IARmCZbJiIotYjdQRzYZFplRwE3xO0Yb0tLbcE=";
 
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-IzMl6dZ8r8CH0eELOzHuFYVuzhQTdSS4NvYFOp7jHIs=";
+  };
+
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail libayatana-appindicator3.so.1 '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1'
@@ -73,24 +81,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
       apple-sdk_14
     ];
 
-  buildAndTestSubdir = "packages/target-tauri";
-
   env = {
-    VERSION_INFO_GIT_REF = finalAttrs.src.tag;
+    VERSION_INFO_GIT_REF = finalAttrs.src.rev;
   };
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm 444 images/tray/deltachat.svg "$out/share/icons/hicolor/scalable/apps/deltachat-tauri.svg"
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
   meta = {
-    changelog = "https://github.com/deltachat/deltachat-desktop/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    broken = true; # Error Found version mismatched Tauri packages.
     description = "Email-based instant messaging for Desktop";
-    homepage = "https://github.com/deltachat/deltachat-desktop";
+    homepage = "https://github.com/deltachat/deltachat-tauri";
     license = lib.licenses.gpl3Plus;
     mainProgram = "deltachat-tauri";
     maintainers = [ lib.maintainers.dotlambda ];
