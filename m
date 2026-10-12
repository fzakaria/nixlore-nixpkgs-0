From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] python: enable integration tests for cross builds
Date: Mon, 12 Oct 2026 05:03:10 +0000
Message-ID: <573073.patch.ad5be9fd9468@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/ad5be9fd946835a7a30f0d21e51caf4288b77d50
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 .../development/interpreters/python/tests.nix | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index bf09e869ff94..66df46fc50d4 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -128,22 +128,32 @@ let
     {
       # Make sure tkinter is importable. See https://github.com/NixOS/nixpkgs/issues/238990
       tkinter = callPackage ./tests/test_tkinter {
-        interpreter = python;
-      };
-    }
-    // lib.optionalAttrs (python.isPy3k && python.pythonOlder "3.13" && !stdenv.hostPlatform.isDarwin) {
-      # darwin has no split-debug
-      # fails on python3.13
-      cpython-gdb = callPackage ./tests/test_cpython_gdb {
-        interpreter = python;
+        interpreter = python.pythonOnBuildForHost;
       };
     }
+    //
+      lib.optionalAttrs
+        (
+          python.isPy3k
+          # Fails on Python 3.13.
+          && python.pythonOlder "3.13"
+          # Darwin has no split-debug.
+          && !stdenv.buildPlatform.isDarwin
+        )
+        {
+          cpython-gdb = callPackage ./tests/test_cpython_gdb {
+            interpreter = python.pythonOnBuildForHost;
+
+            # GDB must target the build platform to debug this interpreter.
+            gdb = pkgs.pkgsBuildBuild.gdb;
+          };
+        }
     // lib.optionalAttrs (python.isPy3k && python.pythonOlder "3.13") {
       # Before the addition of NIX_PYTHONPREFIX mypy was broken with typed packages
       # mypy does not yet support python3.13
       # https://github.com/python/mypy/issues/17264
       nix-pythonprefix-mypy = callPackage ./tests/test_nix_pythonprefix {
-        interpreter = python;
+        interpreter = python.pythonOnBuildForHost;
       };
     }
   );
@@ -375,4 +385,5 @@ in
 overrideTests
 // editableTests
 // environmentTests
-// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (integrationTests // condaTests)
+// integrationTests
+// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) condaTests
