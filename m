From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/93] azure-cli: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:10 +0000
Message-ID: <516961.patch.92a37273f38b@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/92a37273f38b95fb7ab66aabd94520ab2c951711
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 01c2a4516808..7305243e1c99 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -64,7 +64,7 @@ let
             inherit description;
             inherit (azure-cli.meta) platforms maintainers;
             homepage = "https://github.com/Azure/azure-cli-extensions";
-            changelog = "https://github.com/Azure/azure-cli-extensions/blob/main/src/${pname}/HISTORY.rst";
+            changelog = "https://github.com/Azure/azure-cli-extensions/blob/main/src/azure-cli/HISTORY.rst";
             license = lib.licenses.mit;
             sourceProvenance = [ lib.sourceTypes.fromSource ];
           }
@@ -82,15 +82,13 @@ let
     self;
 
   # Update script for azure cli extensions. Currently only works for manual extensions.
-  extensionUpdateScript =
-    { pname }:
-    [
-      "${lib.getExe azure-cli.extensions-tool}"
-      "--cli-version"
-      "${azure-cli.version}"
-      "--extension"
-      "${pname}"
-    ];
+  extensionUpdateScript = [
+    "${lib.getExe azure-cli.extensions-tool}"
+    "--cli-version"
+    "${azure-cli.version}"
+    "--extension"
+    "azure-cli"
+  ];
 
   # Test that the Azure CLI can be built with the given extensions, and that
   # the extensions are recognized by the CLI and listed in the output.
@@ -419,7 +417,7 @@ py.pkgs.toPythonApplication (
         inherit (azure-cli) extensions-tool;
       };
 
-      generate-extensions = writeShellScriptBin "${pname}-update-extensions" ''
+      generate-extensions = writeShellScriptBin "azure-cli-update-extensions" ''
         ${lib.getExe azure-cli.extensions-tool} --cli-version ${azure-cli.version} --commit
       '';
 
