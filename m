From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pytest-ansible: 25.5.0 -> 25.6.3
Date: Fri, 08 Aug 2025 09:01:58 +0000
Message-ID: <431958.patch.d93477c3b7b7@nixpkgs.nixlore.dev>
In-Reply-To: <431958@nixpkgs.nixlore.dev>
References: <431958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431958/commits/d93477c3b7b73ecfd9177ab8199364daa5fa2191
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-ansible/default.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index 226f7d8c0b6c..85a9518ee499 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -8,6 +8,9 @@
   fetchFromGitHub,
   packaging,
   pytest,
+  pytest-plus,
+  pytest-sugar,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -16,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-ansible";
-  version = "25.5.0";
+  version = "25.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -25,7 +28,7 @@ buildPythonPackage rec {
     owner = "ansible";
     repo = "pytest-ansible";
     tag = "v${version}";
-    hash = "sha256-k6JFaB5VbUCwknN8SkNotdPRvSvW1tFmTx5p3hGfesg=";
+    hash = "sha256-NOvVzZCqbPbzbDgrs94qgS82c+8U+ysyH/LdQRsawt4=";
   };
 
   postPatch = ''
@@ -44,6 +47,9 @@ buildPythonPackage rec {
     ansible-core
     ansible-compat
     packaging
+    pytest-plus
+    pytest-sugar
+    pytest-xdist
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -55,6 +61,8 @@ buildPythonPackage rec {
   enabledTestPaths = [ "tests/" ];
 
   disabledTests = [
+    # pytest unrecognized arguments in test_pool.py
+    "test_ansible_test"
     # Host unreachable in the inventory
     "test_become"
     # [Errno -3] Temporary failure in name resolution
