From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-mbedtls: 2.8.0 -> 2.10.1
Date: Mon, 25 Aug 2025 20:21:03 +0000
Message-ID: <436874.patch.5df7866aeab6@nixpkgs.nixlore.dev>
In-Reply-To: <436874@nixpkgs.nixlore.dev>
References: <436874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436874/commits/5df7866aeab6313535bd8d844418930324a7ce49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-mbedtls/default.nix        | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-mbedtls/default.nix b/pkgs/development/python-modules/python-mbedtls/default.nix
index 8459559938c7..758a9c1b24bb 100644
--- a/pkgs/development/python-modules/python-mbedtls/default.nix
+++ b/pkgs/development/python-modules/python-mbedtls/default.nix
@@ -12,28 +12,30 @@
 
 buildPythonPackage rec {
   pname = "python-mbedtls";
-  version = "2.8.0";
-  format = "setuptools";
+  version = "2.10.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Synss";
     repo = "python-mbedtls";
     rev = version;
-    hash = "sha256-gMFludfAprQ/1JR77Ee6/xVvGLJ9pY1LrouLpSKVrzk=";
+    hash = "sha256-eKKb12G/0QAcwtv5Yk/92QXhMipeKOfKR1JEaNHDIlg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools
   ];
 
   buildInputs = [ mbedtls_2 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     certifi
     typing-extensions
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "mbedtls" ];
