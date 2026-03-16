From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.py-moneyed: drop
Date: Mon, 16 Mar 2026 04:12:27 +0000
Message-ID: <500291.patch.3603c9914c43@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/3603c9914c43443042ed4331a33d56e4e665218c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-moneyed/default.nix     | 38 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-moneyed/default.nix

diff --git a/pkgs/development/python-modules/py-moneyed/default.nix b/pkgs/development/python-modules/py-moneyed/default.nix
deleted file mode 100644
index e839d6ec1958..000000000000
--- a/pkgs/development/python-modules/py-moneyed/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  babel,
-  pythonOlder,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "py-moneyed";
-  version = "3.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SQbw8CzyuR7bouFW8tTpp48iQFmrjI+i/yYjDHXYlOg=";
-  };
-
-  dependencies = [
-    babel
-    typing-extensions
-  ];
-
-  pythonImportsCheck = [ "moneyed" ];
-
-  build-system = [ setuptools ];
-
-  meta = {
-    description = "Provides Currency and Money classes for use in your Python code.";
-    homepage = "https://github.com/py-moneyed/py-moneyed";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3a8802df20f..cd681c56e654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13090,8 +13090,6 @@ self: super: with self; {
 
   py-melissa-climate = callPackage ../development/python-modules/py-melissa-climate { };
 
-  py-moneyed = callPackage ../development/python-modules/py-moneyed { };
-
   py-multiaddr = callPackage ../development/python-modules/py-multiaddr { };
 
   py-multibase = callPackage ../development/python-modules/py-multibase { };
