From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] python: enable environment tests for cross builds
Date: Mon, 12 Oct 2026 05:03:09 +0000
Message-ID: <573073.patch.eee49bfca651@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/eee49bfca651f0540f9023cf78619a6b9a8b015a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 pkgs/development/interpreters/python/tests.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 863669e70e76..bf09e869ff94 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -19,9 +19,11 @@ let
   # we aim to support.
   environmentTests =
     let
+      inherit (python) pythonOnBuildForHost;
+
       environments =
         let
-          inherit python;
+          python = pythonOnBuildForHost;
           pythonEnv = python.withPackages (ps: [ ]);
           pythonVirtualEnv =
             if python.isPy3k then
@@ -43,7 +45,7 @@ let
             is_virtualenv = "False";
           };
         }
-        // lib.optionalAttrs (!python.isPyPy && !stdenv.hostPlatform.isDarwin) {
+        // lib.optionalAttrs (!python.isPyPy && !stdenv.buildPlatform.isDarwin) {
           # Use virtualenv from a Nix env.
           # Fails on darwin with
           #   virtualenv: error: argument dest: the destination . is not write-able at /nix/store
@@ -104,7 +106,7 @@ let
           (
             {
               inherit (python) pythonVersion;
-              pythonPrefix = python;
+              pythonPrefix = pythonOnBuildForHost;
             }
             // attrs
           )
@@ -372,6 +374,5 @@ let
 in
 overrideTests
 // editableTests
-// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (
-  environmentTests // integrationTests // condaTests
-)
+// environmentTests
+// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (integrationTests // condaTests)
