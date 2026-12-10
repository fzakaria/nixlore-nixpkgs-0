From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cython: add smoke test to passthru.tests
Date: Thu, 10 Dec 2026 21:45:40 +0000
Message-ID: <600512.patch.0c6d25fe092b@nixpkgs.nixlore.dev>
In-Reply-To: <600512@nixpkgs.nixlore.dev>
References: <600512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600512/commits/0c6d25fe092b9c3cb035dc86bc43bf8006c09edc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cython/default.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 41e5c0b8606e..0b4dbfbefa55 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -6,11 +6,11 @@
   ncurses,
   numpy,
   pkg-config,
-  pygame-ce,
   python,
-  sage, # Reverse dependency
+  runCommandLocal,
   setuptools,
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -83,7 +83,19 @@ buildPythonPackage (finalAttrs: {
     # bulk updater uses wrong tag
     skipBulkUpdate = true;
     tests = {
-      inherit pygame-ce sage;
+      # See https://github.com/cython/cython/blob/3.3.2/pyproject.toml#L15-L21
+      smoke =
+        runCommandLocal "cython-smoke-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              writableTmpDirAsHomeHook
+            ];
+          }
+          ''
+            set -eu -o pipefail
+            cython ${finalAttrs.src}/Cython/Compiler/{Visitor.py,Scanning.py,Parsing.py} -o $out
+          '';
     };
   };
 
