From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] azure-functions-core-tools: add updateScript
Date: Sun, 27 Sep 2026 12:48:07 +0000
Message-ID: <567478.patch.1eb2ad6efff7@nixpkgs.nixlore.dev>
In-Reply-To: <567478@nixpkgs.nixlore.dev>
References: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478/commits/1eb2ad6efff7c6575ff2bd035295c7d74a2c19b1
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-functions-core-tools/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
index f37cc27ae3d8..5be69b6958c8 100644
--- a/pkgs/by-name/az/azure-functions-core-tools/package.nix
+++ b/pkgs/by-name/az/azure-functions-core-tools/package.nix
@@ -6,6 +6,11 @@
   buildDotnetModule,
   dotnetCorePackages,
   go,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  writeShellApplication,
+  common-updater-scripts,
+  yq,
 }:
 let
   version = "4.8.0";
@@ -18,6 +23,7 @@ let
     hash = "sha256-OY2FPzST1ejU+OPccv7Qvd8cM3gtiiL2CQNj2APDIx0=";
   };
 
+  # This contains project templates for non-dotnet languages.
   templates = fetchurl {
     url = "https://cdn.functions.azure.com/public/TemplatesApi/${templatesVersion}.zip";
     hash = "sha256-YYKBwd69TIHQKF1r8BzlzIyDLJBcCqtAbK3FhNvA+5s=";
@@ -54,6 +60,37 @@ buildDotnetModule {
       --replace-fail "CheckExitCode(\"/bin/bash" "CheckExitCode(\"${stdenv.shell}"
   '';
 
+  passthru = {
+    # expose so that update-source-version can properly update the templates version
+    inherit templatesVersion templates;
+
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      (lib.getExe (writeShellApplication {
+        name = "update-templates";
+        runtimeInputs = [
+          common-updater-scripts
+          yq
+        ];
+        text = ''
+          src=$(nix-build --no-out-link -A "$UPDATE_NIX_ATTR_PATH".src)
+          latestTemplatesVersion=$(
+            xq -r '
+              .Project.PropertyGroup[] |
+              select(has("TemplatesJsonVersion")) |
+              .TemplatesJsonVersion' \
+            "$src/eng/build/Templates.targets"
+          )
+
+          update-source-version "$UPDATE_NIX_ATTR_PATH" \
+            "$latestTemplatesVersion" \
+            --source-key=templates \
+            --version-key=templatesVersion
+        '';
+      }))
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/Azure/azure-functions-core-tools";
     description = "Command line tools for Azure Functions";
