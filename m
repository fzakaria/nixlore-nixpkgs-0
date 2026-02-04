From: "Josh Godsiff" <josh.godsiff@corro.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] smithy-cli: Add passthrough tests
Date: Wed, 04 Feb 2026 03:56:46 +0000
Message-ID: <486815.patch.0eb3bd759eca@nixpkgs.nixlore.dev>
In-Reply-To: <486815@nixpkgs.nixlore.dev>
References: <486815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486815/commits/0eb3bd759eca517b50a63786cee3c9190249d4a7
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/package.nix | 45 ++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index e0717ac0cace..ebee4d926684 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -3,6 +3,9 @@
   stdenvNoCC,
   fetchzip,
   jdk17,
+  testers,
+  runCommand,
+  writeText,
 }:
 
 let
@@ -31,7 +34,7 @@ let
     sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-cli";
   inherit version;
 
@@ -61,6 +64,44 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    validate =
+      let
+        sampleModel = writeText "example.smithy" ''
+          $version: "2.0"
+
+          namespace example
+
+          service ExampleService {
+              version: "2023-01-01"
+              operations: [GetUser]
+          }
+
+          operation GetUser {
+              input: GetUserInput
+              output: GetUserOutput
+          }
+
+          structure GetUserInput {
+              @required
+              userId: String
+          }
+
+          structure GetUserOutput {
+              @required
+              name: String
+          }
+        '';
+      in
+      runCommand "smithy-cli-validate-test" { } ''
+        ${lib.getExe finalAttrs.finalPackage} validate ${sampleModel}
+        touch $out
+      '';
+  };
+
   meta = {
     description = "CLI for the Smithy interface definition language (IDL)";
     homepage = "https://smithy.io/";
@@ -71,4 +112,4 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.joshgodsiff ];
     platforms = lib.attrNames sources;
   };
-}
+})
