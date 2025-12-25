From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: use correct name for passthru.updateScript
Date: Thu, 25 Dec 2025 15:26:13 +0000
Message-ID: <474134.patch.6148d467396f@nixpkgs.nixlore.dev>
In-Reply-To: <474134@nixpkgs.nixlore.dev>
References: <474134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474134/commits/6148d467396f158e72ca3f603198fd91c6dfdf93
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argc/package.nix                           | 2 +-
 pkgs/by-name/em/emhash/package.nix                         | 2 +-
 pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix | 2 +-
 pkgs/by-name/sc/scrutiny/package.nix                       | 4 ++--
 pkgs/by-name/st/statix/package.nix                         | 2 +-
 pkgs/shells/nushell/plugins/semver.nix                     | 2 +-
 6 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 87eb027d78b5..fc9b1d53ef58 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--argc-version";
 
   passthru = {
-    update-script = nix-update-script { };
+    updateScript = nix-update-script { };
     tests = {
       cross =
         (
diff --git a/pkgs/by-name/em/emhash/package.nix b/pkgs/by-name/em/emhash/package.nix
index 8a66cc2f4e7d..72f7d26dbade 100644
--- a/pkgs/by-name/em/emhash/package.nix
+++ b/pkgs/by-name/em/emhash/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_BENCHMARKS=Off"
   ];
 
-  passthru.update-script = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/ktprime/emhash";
diff --git a/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix b/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix
index 13c7ed9ef140..96ea96953512 100644
--- a/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix
@@ -18,7 +18,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-/m0+z2fSwX77zRY4Yg4xdyI/ZEzAKNUuicaqz0b8f5w=";
 
-  passthru.update-script = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Formatter plugin for Jinja2 template files";
diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index d4305708d718..8ddd1898dbcc 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -38,7 +38,7 @@ let
       runHook postInstall
     '';
 
-    passthru.updatescript = nix-update-script { };
+    passthru.updateScript = nix-update-script { };
   };
 in
 buildGoModule rec {
@@ -60,7 +60,7 @@ buildGoModule rec {
   '';
 
   passthru.tests.scrutiny = nixosTests.scrutiny;
-  passthru.updatescript = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";
diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 5dc2d89a53cc..ed6e9d7963c2 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.update-script = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Lints and suggestions for the nix programming language";
diff --git a/pkgs/shells/nushell/plugins/semver.nix b/pkgs/shells/nushell/plugins/semver.nix
index 8ee173376782..131106f8c63b 100644
--- a/pkgs/shells/nushell/plugins/semver.nix
+++ b/pkgs/shells/nushell/plugins/semver.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-5W0GbKz18rQ+3TjNanzV4H4LE/7TLZ+8/FbGHffE2RY=";
 
-  passthru.update-script = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Nushell plugin to work with semver versions";
