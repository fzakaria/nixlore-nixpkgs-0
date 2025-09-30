From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] cpython: add tests
Date: Tue, 30 Sep 2025 16:24:40 +0000
Message-ID: <447520.patch.29737eab4b9d@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/29737eab4b9ddfa441a1ccaec7feb449cfa16324
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/default.nix   | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 85a7b65898ca..678a6bf4188c 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -95,6 +95,7 @@
 
   # tests
   testers,
+  runCommand,
 
   # allow pythonMinimal to prevent accidental dependencies it doesn't want
   # Having this as an option is useful to allow overriding, eg. adding things to
@@ -832,9 +833,24 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
 
-    tests = passthru.tests // {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
+    tests =
+      passthru.tests
+      // {
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      }
+      // (
+        let
+          testPython =
+            name: script:
+            runCommand "python-test-${name}" {
+              inherit script;
+            } ''"${lib.getExe finalAttrs.finalPackage}" -c "$script" > "$out"'';
+        in
+        {
+          sax = testPython "sax" "import xml.sax;xml.sax.make_parser()";
+          semaphore = testPython "semaphore" "from _multiprocessing import SemLock";
+        }
+      );
   };
 
   enableParallelBuilding = true;
