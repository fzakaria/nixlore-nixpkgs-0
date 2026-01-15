From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.tensorrt-samples.passthru: tidy expression and expose mkTester
Date: Thu, 15 Jan 2026 23:57:49 +0000
Message-ID: <480527.patch.2823c80b9020@nixpkgs.nixlore.dev>
In-Reply-To: <480527@nixpkgs.nixlore.dev>
References: <480527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480527/commits/2823c80b9020856244becf6c010347de87c85fe7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 99885ce0127c8d4b56d3a09a1c375d46012f0ce6)
---
 .../packages/tensorrt-samples/passthru.nix    | 60 +++++++++----------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 6b3481ff6278..a91317465ced 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -30,40 +30,40 @@ in
         }
     );
 
-  # TODO(@connorbaker): A number of the tests fail with 10.2:
-  # API Usage Error (Unable to load library: libnvinfer_builder_resource_win.so.10.2.0:
-  # libnvinfer_builder_resource_win.so.10.2.0: cannot open shared object file: No such file or directory)
+  mkTester =
+    name: cmdArgs:
+    writeShellApplication {
+      name = finalAttrs.name + "-tester-" + name;
+      runtimeInputs = [ finalAttrs.finalPackage ];
+      text = ''
+        ${lib.toShellVar "cmdArgs" cmdArgs}
+        echo "running ''${cmdArgs[*]@Q}"
+        "''${cmdArgs[@]}"
+      '';
+    };
+
   # TODO(@connorbaker): Add tests for trtexec.
   testers =
     let
-      mkTester =
-        name: cmdArgs:
-        writeShellApplication {
-          name = finalAttrs.name + "-tester-" + name;
-          runtimeInputs = [ finalAttrs.finalPackage ];
-          text = ''
-            ${lib.toShellVar "cmdArgs" cmdArgs}
-            echo "running ''${cmdArgs[*]@Q}"
-            "''${cmdArgs[@]}"
-          '';
-        };
+      mkTesters = lib.flip import {
+        inherit (finalAttrs.passthru) mkTester sample-data;
+        inherit
+          atLeast
+          backendStdenv
+          finalAttrs
+          lib
+          older
+          ;
+      };
     in
-    lib.packagesFromDirectoryRecursive {
-      callPackage =
-        path: _:
-        import path {
-          inherit (finalAttrs.passthru) sample-data;
-          inherit
-            atLeast
-            backendStdenv
-            finalAttrs
-            lib
-            mkTester
-            older
-            ;
-        };
-      directory = ./testers;
-    };
+    # Filter out sets of testers which are completely empty (not available on this architecture, this version, etc.).
+    lib.filterAttrs (_: attrs: attrs != { }) (
+      # Construct all the testers from the filesystem.
+      lib.packagesFromDirectoryRecursive {
+        callPackage = path: _: mkTesters path;
+        directory = ./testers;
+      }
+    );
 
   # Wrap each of the derivations in testers in a runCommand.
   tests = lib.mapAttrsRecursiveCond (as: !(lib.isDerivation as)) (
