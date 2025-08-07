From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.canopen: refactor
Date: Thu, 07 Aug 2025 16:19:15 +0000
Message-ID: <431788.patch.71263d016a93@nixpkgs.nixlore.dev>
In-Reply-To: <431788@nixpkgs.nixlore.dev>
References: <431788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431788/commits/71263d016a93915a8ab3b1a1f7c20af9ece8630d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/canopen/default.nix        | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/canopen/default.nix b/pkgs/development/python-modules/canopen/default.nix
index 0ff10b22532b..0a2ec5b2093d 100644
--- a/pkgs/development/python-modules/canopen/default.nix
+++ b/pkgs/development/python-modules/canopen/default.nix
@@ -1,32 +1,30 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  python-can,
   canmatrix,
+  fetchPypi,
   pytestCheckHook,
-  pythonOlder,
+  python-can,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "canopen";
   version = "2.4.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IKhLxJizTa3XnOzkZ9O74ZWRwcAqjzkzG8xgZcTYsus=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
-    python-can
-    canmatrix
-  ];
+  dependencies = [ python-can ];
+
+  optional-dependencies = {
+    db_export = [ canmatrix ];
+  };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
