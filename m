From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.xcaplib: rename to python3-xcaplib
Date: Wed, 21 Oct 2026 07:48:58 +0000
Message-ID: <576727.patch.35b59a2ea7f0@nixpkgs.nixlore.dev>
In-Reply-To: <576727@nixpkgs.nixlore.dev>
References: <576727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576727/commits/35b59a2ea7f0776f0fce5dd0d73aca551f99bc42
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise:

```
> No package metadata was found for xcaplib
> This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
> Use the normalized name for the derivation's pname and its attribute name in python3Packages.
> See https://packaging.python.org/en/latest/specifications/name-normalization/.
```
---
 pkgs/by-name/sy/sylkserver/package.nix        |  2 +-
 .../python3-xcaplib/default.nix               | 50 +++++++++++++++++++
 .../python-modules/xcaplib/default.nix        | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 54 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/python-modules/python3-xcaplib/default.nix
 delete mode 100644 pkgs/development/python-modules/xcaplib/default.nix

diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 39041cf92a89..4f84cbbbf17a 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -33,9 +33,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3-gnutls
     python3-msrplib
     python3-sipsimple
+    python3-xcaplib
     systemd-python
     wokkel
-    xcaplib
   ];
 
   pythonImportsCheck = [ "sylk" ];
diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
new file mode 100644
index 000000000000..8abdf07b6f90
--- /dev/null
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lxml,
+  twisted,
+  python3-application,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage {
+  pname = "python3-xcaplib";
+  # latest commit is needed for python 3.13 compat.
+  version = "2.0.2-unstable-2026-07-09";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-xcaplib";
+    rev = "73cc7f405f2a10fd113b5cbbc80e4b3fc5537236";
+    hash = "sha256-67go56VUKbZOyaofpurfN50acpzBrzzmjrGqh7mUKZg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    lxml
+    twisted
+    python3-application
+  ];
+
+  # the one and only upstream test relies on networking
+  doCheck = false;
+
+  pythonImportsCheck = [ "xcaplib" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "XCAP (RFC4825) client library";
+    homepage = "https://github.com/AGProjects/python3-xcaplib";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.ngi ];
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    mainProgram = "xcapclient3";
+  };
+}
diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
deleted file mode 100644
index 12f4947f726d..000000000000
--- a/pkgs/development/python-modules/xcaplib/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  lxml,
-  twisted,
-  python3-application,
-  unstableGitUpdater,
-}:
-
-buildPythonPackage {
-  pname = "xcaplib";
-  # latest commit is needed for python 3.13 compat.
-  version = "2.0.2-unstable-2026-07-09";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = "python3-xcaplib";
-    rev = "73cc7f405f2a10fd113b5cbbc80e4b3fc5537236";
-    hash = "sha256-67go56VUKbZOyaofpurfN50acpzBrzzmjrGqh7mUKZg=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    lxml
-    twisted
-    python3-application
-  ];
-
-  # the one and only upstream test relies on networking
-  doCheck = false;
-
-  pythonImportsCheck = [ "xcaplib" ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "XCAP (RFC4825) client library";
-    homepage = "https://github.com/AGProjects/python3-xcaplib";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.ngi ];
-    maintainers = [ lib.maintainers.ethancedwards8 ];
-    mainProgram = "xcapclient3";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5dd979a50334..5c53bb89f3d2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -834,6 +834,7 @@ mapAliases {
   x11_hash = throw "'x11_hash' has been renamed to/replaced by 'x11-hash'"; # Converted to throw 2025-10-29
   xapp = throw "'xapp' has been renamed to/replaced by 'python-xapp'"; # Converted to throw 2025-10-29
   xbox-webapi = throw "xbox-webapi was removed because Home Assistant switched to python-xbox"; # added 2025-12-03
+  xcaplib = warnAlias "'xcaplib' has been renamed to/replaced by 'python3-xcaplib'" python3-xcaplib; # added 2026-10-21
   xlib = python-xlib; # added 2026-06-21
   XlsxWriter = throw "'XlsxWriter' has been renamed to/replaced by 'xlsxwriter'"; # Converted to throw 2025-10-29
   y-py = throw "'y-py' has been removed as it was archived upstream; consider using 'pycrdt' instead"; # Added 2026-01-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0454b7925f68..4383dcc19e7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17407,6 +17407,8 @@ self: super: with self; {
 
   python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };
 
+  python3-xcaplib = callPackage ../development/python-modules/python3-xcaplib { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   pythonefl = callPackage ../development/python-modules/python-efl { };
@@ -22854,8 +22856,6 @@ self: super: with self; {
 
   xboxapi = callPackage ../development/python-modules/xboxapi { };
 
-  xcaplib = callPackage ../development/python-modules/xcaplib { };
-
   xcffib = callPackage ../development/python-modules/xcffib { };
 
   xclim = callPackage ../development/python-modules/xclim { };
