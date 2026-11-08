From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apache-beam: relax pillow
Date: Sun, 08 Nov 2026 18:14:44 +0000
Message-ID: <585031.patch.2c9620571565@nixpkgs.nixlore.dev>
In-Reply-To: <585031@nixpkgs.nixlore.dev>
References: <585031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585031/commits/2c9620571565546b900578e83e835eadf1f831fd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-beam/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 3e11f7efa3c8..58d9e503ce28 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -98,12 +98,6 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "  copy_tests_from_docs()" ""
   '';
 
-  pythonRelaxDeps = [
-    "numpy"
-    "objsize"
-    "protobuf"
-  ];
-
   build-system = [
     cython
     distlib
@@ -117,6 +111,12 @@ buildPythonPackage (finalAttrs: {
     yapf
   ];
 
+  pythonRelaxDeps = [
+    "numpy"
+    "objsize"
+    "pillow"
+    "protobuf"
+  ];
   dependencies = [
     beartype
     crcmod
