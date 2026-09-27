From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] azure-functions-core-tools: add tests
Date: Sun, 27 Sep 2026 12:48:12 +0000
Message-ID: <567478.patch.c06dc8b4004a@nixpkgs.nixlore.dev>
In-Reply-To: <567478@nixpkgs.nixlore.dev>
References: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478/commits/c06dc8b4004ad76ef9ff1e77a4ca5e5b2696e5ba
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic smoke tests that verify `func init` passess for every
runtime/language combination.
---
 .../az/azure-functions-core-tools/package.nix |   3 +
 .../az/azure-functions-core-tools/tests.nix   | 161 ++++++++++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/az/azure-functions-core-tools/tests.nix

diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
index 37a09221e188..e6a5e5086ee6 100644
--- a/pkgs/by-name/az/azure-functions-core-tools/package.nix
+++ b/pkgs/by-name/az/azure-functions-core-tools/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
+  callPackage,
   _experimental-update-script-combinators,
   nix-update-script,
   writeShellApplication,
@@ -64,6 +65,8 @@ buildDotnetModule {
   '';
 
   passthru = {
+    tests = callPackage ./tests.nix { };
+
     # expose so that update-source-version can properly update the templates version
     inherit templatesVersion templates;
 
diff --git a/pkgs/by-name/az/azure-functions-core-tools/tests.nix b/pkgs/by-name/az/azure-functions-core-tools/tests.nix
new file mode 100644
index 000000000000..60852fc0f15c
--- /dev/null
+++ b/pkgs/by-name/az/azure-functions-core-tools/tests.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  testers,
+  runCommand,
+  azure-functions-core-tools,
+  go,
+  python3,
+}:
+
+{
+  version = testers.testVersion {
+    package = azure-functions-core-tools;
+    command = "func --version";
+  };
+
+  # Builds an attrset of tests for the `func init` command,
+  # for each runtime, with a set of expected files to be created.
+  # We also test a cartesian product of runtime-specific arguments, such as language.
+  func-init =
+    let
+      mkInitTest =
+        name:
+        { args, expectedFiles }:
+        runCommand "azure-functions-core-tools-test-init-${name}"
+          {
+            nativeBuildInputs = [
+              azure-functions-core-tools
+              go
+              python3
+            ];
+          }
+          ''
+            set -e
+            export HOME="$(mktemp -d)"
+
+            func init --offline --no-bundle ${args}
+
+            for file in ${
+              lib.concatStringsSep " " (
+                expectedFiles
+                ++ [
+                  ".gitignore"
+                  "host.json"
+                  "local.settings.json"
+                ]
+              )
+            }; do
+              echo "Checking for $file"
+              test -f "$file"
+            done
+
+            touch "$out"
+          '';
+
+      runtimes = [
+        {
+          name = "dotnet-isolated";
+          args = {
+            language = [
+              "csharp"
+              "fsharp"
+            ];
+            target-framework = [
+              "net8.0"
+              "net9.0"
+              "net10.0"
+            ];
+          };
+          expectedFiles = [ ];
+        }
+        {
+          name = "dotnet";
+          args = {
+            language = [
+              "csharp"
+            ];
+            target-framework = [
+              "net8.0"
+            ];
+          };
+          expectedFiles = [ ];
+        }
+        {
+          name = "node";
+          args = {
+            language = [
+              "javascript"
+              "typescript"
+            ];
+            model = [
+              "v3"
+              "v4"
+            ];
+          };
+          expectedFiles = [
+            "package.json"
+          ];
+        }
+        {
+          name = "python";
+          args = {
+            model = [
+              "v1"
+              "v2"
+            ];
+          };
+          expectedFiles = [
+            "requirements.txt"
+          ];
+        }
+        {
+          name = "go";
+          args = { };
+          expectedFiles = [
+            "go.mod"
+            "main.go"
+          ];
+        }
+        {
+          name = "powershell";
+          args = { };
+          expectedFiles = [ "requirements.psd1" ];
+        }
+      ];
+    in
+    lib.pipe runtimes [
+      (lib.map (
+        runtime:
+        lib.nameValuePair runtime.name (
+          lib.pipe runtime.args [
+            (lib.mapCartesianProduct (
+              args:
+              let
+                variant =
+                  if args == { } then
+                    "default"
+                  else
+                    lib.pipe args [
+                      lib.attrValues
+                      (lib.concatStringsSep "-")
+                      (lib.replaceStrings [ "." ] [ "-" ])
+                    ];
+              in
+              lib.nameValuePair variant (
+                mkInitTest "${runtime.name}-${variant}" {
+                  args = "--worker-runtime ${runtime.name} ${
+                    lib.concatMapAttrsStringSep " " (flag: value: "--${flag} ${args.${flag}}") args
+                  }";
+                  inherit (runtime) expectedFiles;
+                }
+              )
+            ))
+            lib.listToAttrs
+            lib.recurseIntoAttrs
+          ]
+        )
+      ))
+      lib.listToAttrs
+      lib.recurseIntoAttrs
+    ];
+}
