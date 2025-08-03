From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.py-scrypt: remove
Date: Sun, 03 Aug 2025 06:34:31 +0000
Message-ID: <430542.patch.3629b64b8c57@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542/commits/3629b64b8c5728320d0111dd0ef9737276805580
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate package
---
 .../python-modules/py-scrypt/default.nix      | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  2 +-
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-scrypt/default.nix

diff --git a/pkgs/development/python-modules/py-scrypt/default.nix b/pkgs/development/python-modules/py-scrypt/default.nix
deleted file mode 100644
index bf2bf239145a..000000000000
--- a/pkgs/development/python-modules/py-scrypt/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  openssl,
-}:
-
-buildPythonPackage rec {
-  pname = "py-scrypt";
-  version = "0.8.27";
-  format = "setuptools";
-
-  src = fetchPypi {
-    pname = "scrypt";
-    inherit version;
-    hash = "sha256-p7Y3hI7VGMHqKzGp7Kqj9JYWWY2EQt6HBs8fAfur8Kc=";
-  };
-
-  buildInputs = [ openssl ];
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Bindings for scrypt key derivation function library";
-    homepage = "https://pypi.python.org/pypi/scrypt";
-    maintainers = [ ];
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 307b307774ff..4faa55fe87a1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -615,7 +615,7 @@ mapAliases ({
   Pyro5 = pyro5; # added 2023-02-19
   PyRSS2Gen = pyrss2gen; # added 2023-02-19
   pyruckus = throw "pyruckus has been removed, it was deprecrated in favor of aioruckus."; # added 2023-09-07
-  py_scrypt = py-scrypt; # added 2024-01-07
+  py-scrypt = scrypt; # added 2025-08-07
   pysha3 = throw "pysha3 has been removed, use safe-pysha3 instead"; # added 2023-05-20
   pysimplegui = throw "pysimplegui update to v5 broke the package, it now needs a license key to decrypt the source code"; # added 2024-09-16
   pysmart-smartx = pysmart; # added 2021-10-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e5e4e2af05d..b50faa2a12b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12256,8 +12256,6 @@ self: super: with self; {
 
   py-schluter = callPackage ../development/python-modules/py-schluter { };
 
-  py-scrypt = callPackage ../development/python-modules/py-scrypt { };
-
   py-serializable = callPackage ../development/python-modules/py-serializable { };
 
   py-slvs = callPackage ../development/python-modules/py-slvs { };
