From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roslyn-ls: add initialisation tests
Date: Wed, 20 Aug 2025 18:03:19 +0000
Message-ID: <435341.patch.c76be00b8e3b@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341/commits/c76be00b8e3bb8004e8ad51d03d8bdd95b390013
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/package.nix | 44 +++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index bd5385c56cb9..87ec6e89e5e5 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -8,6 +8,8 @@
   roslyn-ls,
   jq,
   writeText,
+  runCommand,
+  expect,
 }:
 let
   pname = "roslyn-ls";
@@ -48,7 +50,7 @@ let
   '';
 
 in
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: rec {
   inherit pname dotnet-sdk dotnet-runtime;
 
   vsVersion = "2.87.26";
@@ -121,7 +123,43 @@ buildDotnetModule rec {
   '';
 
   passthru = {
-    tests.version = testers.testVersion { package = roslyn-ls; };
+    tests =
+      let
+        with-sdk =
+          sdk:
+          runCommand "with-${if sdk ? version then sdk.version else "no"}-sdk"
+            {
+              nativeBuildInputs = [
+                finalAttrs.finalPackage
+                sdk
+                expect
+              ];
+              meta.timeout = 60;
+            }
+            ''
+              HOME=$TMPDIR
+              expect <<"EOF"
+                spawn ${meta.mainProgram} --stdio --logLevel Information --extensionLogDirectory log
+                expect_before timeout {
+                  send_error "timeout!\n"
+                  exit 1
+                }
+                expect "Language server initialized"
+                send \x04
+                expect eof
+                catch wait result
+                exit [lindex $result 3]
+              EOF
+              touch $out
+            '';
+      in
+      {
+        # Make sure we can run with any supported SDK version, as well as without
+        with-net9-sdk = with-sdk dotnetCorePackages.sdk_9_0;
+        with-net10-sdk = with-sdk dotnetCorePackages.sdk_10_0;
+        no-sdk = with-sdk null;
+        version = testers.testVersion { package = finalAttrs.finalPackage; };
+      };
     updateScript = ./update.sh;
   };
 
@@ -133,4 +171,4 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [ konradmalik ];
     mainProgram = "Microsoft.CodeAnalysis.LanguageServer";
   };
-}
+})
