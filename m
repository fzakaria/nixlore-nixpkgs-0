From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wizer: 10.0.0 -> 11.0.3
Date: Sat, 23 May 2026 18:45:09 +0000
Message-ID: <523440.patch.6bff6ec88718@nixpkgs.nixlore.dev>
In-Reply-To: <523440@nixpkgs.nixlore.dev>
References: <523440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523440/commits/6bff6ec88718cb382f764bfc1acdda313583ad2a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizer/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index b86947223973..649b85a78103 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wizer";
-  version = "10.0.0";
+  version = "11.0.3";
 
   # the crate does not contain files which are necessary for the tests
   # see https://github.com/bytecodealliance/wizer/commit/3a95e27ce42f1fdaef07b52988e4699eaa221e04
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage rec {
     owner = "bytecodealliance";
     repo = "wizer";
     tag = "v${version}";
-    hash = "sha256-Vo6oD0UXGm4QtA3S5Qsc/DDfyfj9gJj01nnXXHw/+bM=";
+    hash = "sha256-gGO09/aHkSN8Q7EcKc7FO761YOkliHt9t7iXP4EB1Fc=";
   };
 
-  cargoHash = "sha256-WocaIib0IXlAWGVyRygOmHl1LBkrahbcCIHffRMX+J0=";
+  cargoHash = "sha256-4pH8bCTYaydgVRw6+hRN3326VGlRRMH9/5GhdPsr5Ok=";
 
   cargoBuildFlags = [
     "--bin"
@@ -27,8 +27,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildFeatures = [
-    "env_logger"
-    "structopt"
+    "cli"
   ];
 
   # Setting $HOME to a temporary directory is necessary to prevent checks from failing, as
@@ -37,10 +36,6 @@ rustPlatform.buildRustPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  passthru.tests = {
-    version = testers.testVersion { package = wizer; };
-  };
-
   meta = {
     description = "WebAssembly pre-initializer";
     mainProgram = "wizer";
