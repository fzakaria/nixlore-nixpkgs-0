From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] python3Packges.pyairports: remove due to missing src
Date: Mon, 15 Dec 2025 23:15:33 +0000
Message-ID: <471180.patch.2f8f16e03460@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/2f8f16e034600687109d3d87fa23cf38d0fd01b3
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyairports/default.nix     | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyairports/default.nix

diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
deleted file mode 100644
index d84e10fb1cba..000000000000
--- a/pkgs/development/python-modules/pyairports/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyairports";
-  version = "2.1.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-PWCnJ/zk2oG5xjk+qK4LM9Z7N+zjRN/8hj90njrWK80=";
-  };
-
-  build-system = [ setuptools ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyairports" ];
-
-  meta = {
-    description = "Package which enables airport lookup by 3-letter IATA code";
-    homepage = "https://github.com/ozeliger/pyairports";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6b9f2d3d2532..c73714b2a84a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -321,6 +321,7 @@ mapAliases {
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
+  pyairplanes = throw "'pyairplanes' has been removed because its source has been pulled"; # converted to throw 2025-12-15
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac8cf73dc00c..ad933c4f718a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12869,8 +12869,6 @@ self: super: with self; {
 
   pyairobotrest = callPackage ../development/python-modules/pyairobotrest { };
 
-  pyairports = callPackage ../development/python-modules/pyairports { };
-
   pyairtable = callPackage ../development/python-modules/pyairtable { };
 
   pyairvisual = callPackage ../development/python-modules/pyairvisual { };
