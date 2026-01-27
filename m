From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.slither-analyzer: modernize
Date: Tue, 27 Jan 2026 23:06:42 +0000
Message-ID: <484567.patch.3eff4eb994d9@nixpkgs.nixlore.dev>
In-Reply-To: <484567@nixpkgs.nixlore.dev>
References: <484567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484567/commits/3eff4eb994d9931039057df32c6d7f03db0b9022
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../slither-analyzer/default.nix              | 32 ++++++-------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index d77c8c006510..045574b56631 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  nix-update-script,
   buildPythonPackage,
   crytic-compile,
   fetchFromGitHub,
@@ -9,13 +8,13 @@
   packaging,
   prettytable,
   solc,
+  testers,
+  versionCheckHook,
   web3,
   withSolc ? false,
-  testers,
-  slither-analyzer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "slither-analyzer";
   version = "0.11.5";
   pyproject = true;
@@ -23,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "slither";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-sy1vE9XniwyvvZRFnnKhPfmYh2auHHcMel9sZx2YK3c=";
   };
 
@@ -38,6 +37,8 @@ buildPythonPackage rec {
     web3
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postFixup = lib.optionalString withSolc ''
     wrapProgram $out/bin/slither \
       --prefix PATH : "${lib.makeBinPath [ solc ]}"
@@ -65,22 +66,7 @@ buildPythonPackage rec {
     "slither.vyper_parsing"
   ];
 
-  # Test if the binary works during the build phase.
-  checkPhase = ''
-    runHook preCheck
-
-    HOME="$TEMP" $out/bin/slither --version
-
-    runHook postCheck
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = slither-analyzer;
-    command = "HOME=$TMPDIR slither --version";
-    version = "${version}";
-  };
-
-  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
 
   meta = {
     description = "Static Analyzer for Solidity";
@@ -90,7 +76,7 @@ buildPythonPackage rec {
       contract details, and provides an API to easily write custom analyses.
     '';
     homepage = "https://github.com/trailofbits/slither";
-    changelog = "https://github.com/crytic/slither/releases/tag/${version}";
+    changelog = "https://github.com/crytic/slither/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Plus;
     mainProgram = "slither";
     maintainers = with lib.maintainers; [
@@ -99,4 +85,4 @@ buildPythonPackage rec {
       hellwolf
     ];
   };
-}
+})
