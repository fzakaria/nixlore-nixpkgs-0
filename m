From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyrr: drop
Date: Thu, 12 Feb 2026 01:31:26 +0000
Message-ID: <489607.patch.5d08d2eb0240@nixpkgs.nixlore.dev>
In-Reply-To: <489607@nixpkgs.nixlore.dev>
References: <489607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489607/commits/5d08d2eb0240b17b4c97420280fd4277dc4abc5c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrr/default.nix           | 32 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyrr/default.nix

diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
deleted file mode 100644
index e9f46606b9fd..000000000000
--- a/pkgs/development/python-modules/pyrr/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  multipledispatch,
-  numpy,
-}:
-
-buildPythonPackage {
-  pname = "pyrr";
-  version = "unstable-2022-07-22";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "adamlwgriffiths";
-    repo = "Pyrr";
-    rev = "f6c8698c48a75f3fb7ad0d47d0ce80a04f87ba2f";
-    hash = "sha256-u9O52MQskZRzw0rBH6uPdXdikWLJe7wyBZGNKIFA4BA=";
-  };
-
-  propagatedBuildInputs = [
-    multipledispatch
-    numpy
-  ];
-
-  meta = {
-    description = "3D mathematical functions using NumPy";
-    homepage = "https://github.com/adamlwgriffiths/Pyrr/";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ c0deaddict ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 50e15531d8cc..0bd1f6514ddb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -382,6 +382,7 @@ mapAliases {
   pyRFC3339 = throw "'pyRFC3339' has been renamed to/replaced by 'pyrfc3339'"; # Converted to throw 2025-10-29
   Pyro4 = throw "'Pyro4' has been renamed to/replaced by 'pyro4'"; # Converted to throw 2025-10-29
   Pyro5 = throw "'Pyro5' has been renamed to/replaced by 'pyro5'"; # Converted to throw 2025-10-29
+  pyrr = throw "pyrr has been removed because it is incompatible with NumPy 2.0+"; # Added 2026-02-18
   PyRSS2Gen = throw "'PyRSS2Gen' has been renamed to/replaced by 'pyrss2gen'"; # Converted to throw 2025-10-29
   pyside6-fluent-widgets = throw "pyside6-fluent-widgets has been removed, since it is unmaintained"; # added 2025-08-20
   pysidesix-frameless-window = throw "pysidesix-frameless-window has been removed, since it is unmaintained"; # added 2025-08-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d7e577fd5ae..d83aca66ee87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14593,8 +14593,6 @@ self: super: with self; {
 
   pyroute2 = callPackage ../development/python-modules/pyroute2 { };
 
-  pyrr = callPackage ../development/python-modules/pyrr { };
-
   pyrsistent = callPackage ../development/python-modules/pyrsistent { };
 
   pyrss2gen = callPackage ../development/python-modules/pyrss2gen { };
