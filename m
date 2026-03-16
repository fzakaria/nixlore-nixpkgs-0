From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.ppf-datamatrix: drop
Date: Mon, 16 Mar 2026 04:12:26 +0000
Message-ID: <500291.patch.d0d0d59acdda@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/d0d0d59acddae6d591aaf196978ce45ec7e8f5d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ppf-datamatrix/default.nix | 34 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ppf-datamatrix/default.nix

diff --git a/pkgs/development/python-modules/ppf-datamatrix/default.nix b/pkgs/development/python-modules/ppf-datamatrix/default.nix
deleted file mode 100644
index b4942912fbe4..000000000000
--- a/pkgs/development/python-modules/ppf-datamatrix/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  setuptools-scm,
-  pythonOlder,
-  fetchPypi,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "ppf-datamatrix";
-  version = "0.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jwNNnJDkCPYPixCic7qrgQFMmoHJg9wevcMdTKWsVYI=";
-  };
-
-  doCheck = true;
-  pythonImportsCheck = [ "ppf.datamatrix" ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  build-system = [ setuptools-scm ];
-
-  meta = {
-    description = "Pure-python package to generate data matrix codes.";
-    homepage = "https://github.com/adrianschlatter/ppf.datamatrix";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 923ab072c4db..a3a8802df20f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12727,8 +12727,6 @@ self: super: with self; {
 
   ppdeep = callPackage ../development/python-modules/ppdeep { };
 
-  ppf-datamatrix = callPackage ../development/python-modules/ppf-datamatrix { };
-
   ppft = callPackage ../development/python-modules/ppft { };
 
   ppk2-api = callPackage ../development/python-modules/ppk2-api { };
