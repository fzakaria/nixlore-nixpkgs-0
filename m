From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 19.1.0 -> 19.3.1
Date: Mon, 26 Oct 2026 06:14:42 +0000
Message-ID: <579099.patch.ce85efff8204@nixpkgs.nixlore.dev>
In-Reply-To: <579099@nixpkgs.nixlore.dev>
References: <579099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579099/commits/ce85efff8204c25a9407b3bf8533361343c7a5be
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the package.
- Match electron version to upstream
- gitMinimal is added to the input for build-time tests
- Env var for Angular was set to avoid patching the dart executable

Diff:
https://github.com/super-productivity/super-productivity/compare/v19.1.0...v19.3.1
Changelog:
https://github.com/super-productivity/super-productivity/releases/tag/v19.3.1

Assisted-By: pi-coding-agent (openai gpt-6.1-sol)
---
 .../by-name/su/super-productivity/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 1adbd45b25d2..4b9b34ae9c9c 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -1,8 +1,9 @@
 {
   buildNpmPackage,
   copyDesktopItems,
-  electron_43,
+  electron_44,
   fetchFromGitHub,
+  gitMinimal,
   lib,
   makeDesktopItem,
   nix-update-script,
@@ -15,12 +16,12 @@
   cargo,
 }:
 let
-  electron = electron_43;
+  electron = electron_44;
   nodejs = nodejs_22;
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "19.1.0";
+  version = "19.3.1";
 
   inherit nodejs;
 
@@ -28,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iWiWVUGr3qGcfYqCJg9hkXSTM1eWarYZgWspj3+Bn0Q=";
+    hash = "sha256-RlDpD+dfJiMjXlbVq1hW16eyt+S/IFGiJvoce6ZWAEM=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -74,7 +75,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-vP3wVozl/7KKnJ4CcOzXsljCdQ3Z83Rm0zYEyg1Ce0c=";
+      hash = "sha256-q0mj8EJ2RE/i6u5FjT/Fm+7GyMLnF2FqIxsfKQO2SNU=";
     }
   );
 
@@ -95,9 +96,15 @@ buildNpmPackage (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     CHROMEDRIVER_SKIP_DOWNLOAD = "true";
+    # Use JavaScript Sass implementation instead bundled Dart executable.
+    NG_BUILD_SASS_EMBEDDED = "false";
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
+    # Required by the build-time tests.
+    gitMinimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     cargo
     copyDesktopItems
     rustPlatform.cargoSetupHook
