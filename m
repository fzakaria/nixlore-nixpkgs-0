From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-mypy: enable tests
Date: Mon, 02 Nov 2026 04:22:53 +0000
Message-ID: <582085.patch.95f85bb467e3@nixpkgs.nixlore.dev>
In-Reply-To: <582085@nixpkgs.nixlore.dev>
References: <582085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582085/commits/95f85bb467e3fb2e497e67ec971491686b7f8e33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-mypy/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mypy/default.nix b/pkgs/development/python-modules/pytest-mypy/default.nix
index 0bd12d8cd8bc..85604afd1beb 100644
--- a/pkgs/development/python-modules/pytest-mypy/default.nix
+++ b/pkgs/development/python-modules/pytest-mypy/default.nix
@@ -8,6 +8,8 @@
   mypy,
   setuptools,
   setuptools-scm,
+  pytestCheckHook,
+  pytest-xdist,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,14 +30,18 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     mypy
     filelock
   ];
 
-  # does not contain tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    mypy
+  ];
+
   pythonImportsCheck = [ "pytest_mypy" ];
 
   meta = {
