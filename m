From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.gpg: rename from gpgme
Date: Mon, 26 Oct 2026 18:37:20 +0000
Message-ID: <579339.patch.89e339e5f064@nixpkgs.nixlore.dev>
In-Reply-To: <579339@nixpkgs.nixlore.dev>
References: <579339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579339/commits/89e339e5f0640e4cb339d7b4fb9d5d04a1ccea21
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is gpg.

(cherry picked from commit b29f805a0ab4fa644c2d142f0f316b51caf3acc0)
---
 pkgs/by-name/al/alot/package.nix              |  2 +-
 pkgs/by-name/ca/caerbannog/package.nix        |  2 +-
 pkgs/by-name/gn/gnome-keysign/package.nix     |  2 +-
 pkgs/by-name/ze/zeyple/package.nix            |  2 +-
 .../python-modules/dulwich/default.nix        |  4 +-
 .../python-modules/gpg/default.nix            | 72 +++++++++++++++++++
 .../python-modules/gpgme/default.nix          | 72 -------------------
 .../python-modules/pygpgme/default.nix        |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 10 files changed, 82 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/development/python-modules/gpg/default.nix
 delete mode 100644 pkgs/development/python-modules/gpgme/default.nix

diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
index 1651b1bfe8eb..96edc5a08021 100644
--- a/pkgs/by-name/al/alot/package.nix
+++ b/pkgs/by-name/al/alot/package.nix
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     configobj
-    gpgme
+    gpg
     notmuch2
     python-magic
     standard-mailcap
diff --git a/pkgs/by-name/ca/caerbannog/package.nix b/pkgs/by-name/ca/caerbannog/package.nix
index 0ddb78a0006c..48b662b2fba8 100644
--- a/pkgs/by-name/ca/caerbannog/package.nix
+++ b/pkgs/by-name/ca/caerbannog/package.nix
@@ -47,7 +47,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   propagatedBuildInputs = with python3.pkgs; [
     anytree
     fuzzyfinder
-    gpgme
+    gpg
     pygobject3
   ];
 
diff --git a/pkgs/by-name/gn/gnome-keysign/package.nix b/pkgs/by-name/gn/gnome-keysign/package.nix
index e4043556cab8..4788899abe4e 100644
--- a/pkgs/by-name/gn/gnome-keysign/package.nix
+++ b/pkgs/by-name/gn/gnome-keysign/package.nix
@@ -52,7 +52,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   propagatedBuildInputs = with python3.pkgs; [
     dbus-python
-    gpgme
+    gpg
     magic-wormhole
     pygobject3
     pybluez
diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index dabdc8618f52..3b9dd290e361 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication {
       --replace-fail 'from configparser import SafeConfigParser' 'from configparser import ConfigParser as SafeConfigParser'
   '';
 
-  propagatedBuildInputs = [ python3Packages.gpgme ];
+  propagatedBuildInputs = [ python3Packages.gpg ];
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index aba7fda65e53..89257a8fc291 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -9,7 +9,7 @@
   git,
   glibcLocales,
   gnupg,
-  gpgme,
+  gpg,
   merge3,
   nix-update-script,
   openssh,
@@ -62,7 +62,7 @@ buildPythonPackage (finalAttrs: {
     https = [ urllib3 ];
     merge = [ merge3 ];
     pgp = [
-      gpgme
+      gpg
       gnupg
     ];
     paramiko = [ paramiko ];
diff --git a/pkgs/development/python-modules/gpg/default.nix b/pkgs/development/python-modules/gpg/default.nix
new file mode 100644
index 000000000000..6e2f0991315b
--- /dev/null
+++ b/pkgs/development/python-modules/gpg/default.nix
@@ -0,0 +1,72 @@
+{
+  autoreconfHook,
+  buildPythonPackage,
+  fetchurl,
+  gnupg,
+  gpgme,
+  lib,
+  libgpg-error,
+  setuptools,
+  swig,
+}:
+
+buildPythonPackage rec {
+  pname = "gpg";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "mirror://gnupg/gpgmepy/gpgmepy-${version}.tar.bz2";
+    hash = "sha256-B+EmVkj/UdojjJr3oYs/HcewxmtPIacvJ8dLOWzTM20=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "swig"' ""
+
+    # prevent `packaging.version.InvalidVersion: Invalid version: '2.0.0-unknown'`
+    substituteInPlace autogen.sh \
+      --replace-fail 'tmp="-unknown"' 'tmp=""'
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gpgme # for gpgme-config
+    libgpg-error # for gpg-error-config
+    swig
+  ];
+
+  preBuild = ''
+    # prevent `error: package directory 'gpg' does not exist`
+    mv src gpg
+  '';
+
+  buildInputs = [
+    gpgme
+    libgpg-error
+  ];
+
+  pythonImportsCheck = [ "gpg" ];
+
+  nativeCheckInputs = [
+    gnupg
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    make -C tests
+
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://dev.gnupg.org/source/gpgmepy/browse/master/NEWS;gpgmepy-${version}?as=remarkup";
+    description = "Python bindings to the GPGME API of the GnuPG cryptography library";
+    homepage = "https://dev.gnupg.org/source/gpgmepy/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
deleted file mode 100644
index 1aa561bee793..000000000000
--- a/pkgs/development/python-modules/gpgme/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  autoreconfHook,
-  buildPythonPackage,
-  fetchurl,
-  gnupg,
-  gpgme,
-  lib,
-  libgpg-error,
-  setuptools,
-  swig,
-}:
-
-buildPythonPackage rec {
-  pname = "gpgme";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchurl {
-    url = "mirror://gnupg/gpgmepy/gpgmepy-${version}.tar.bz2";
-    hash = "sha256-B+EmVkj/UdojjJr3oYs/HcewxmtPIacvJ8dLOWzTM20=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "swig"' ""
-
-    # prevent `packaging.version.InvalidVersion: Invalid version: '2.0.0-unknown'`
-    substituteInPlace autogen.sh \
-      --replace-fail 'tmp="-unknown"' 'tmp=""'
-  '';
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gpgme # for gpgme-config
-    libgpg-error # for gpg-error-config
-    swig
-  ];
-
-  preBuild = ''
-    # prevent `error: package directory 'gpg' does not exist`
-    mv src gpg
-  '';
-
-  buildInputs = [
-    gpgme
-    libgpg-error
-  ];
-
-  pythonImportsCheck = [ "gpg" ];
-
-  nativeCheckInputs = [
-    gnupg
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    make -C tests
-
-    runHook postCheck
-  '';
-
-  meta = {
-    changelog = "https://dev.gnupg.org/source/gpgmepy/browse/master/NEWS;gpgmepy-${version}?as=remarkup";
-    description = "Python bindings to the GPGME API of the GnuPG cryptography library";
-    homepage = "https://dev.gnupg.org/source/gpgmepy/";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.dotlambda ];
-  };
-}
diff --git a/pkgs/development/python-modules/pygpgme/default.nix b/pkgs/development/python-modules/pygpgme/default.nix
index 0b3e07ee068c..f04f0898c6b7 100644
--- a/pkgs/development/python-modules/pygpgme/default.nix
+++ b/pkgs/development/python-modules/pygpgme/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchurl,
-  gpgme,
+  gpg,
   isPyPy,
   pythonAtLeast,
 }:
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   # error: invalid command 'test'
   doCheck = false;
 
-  propagatedBuildInputs = [ gpgme ];
+  propagatedBuildInputs = [ gpg ];
 
   meta = {
     homepage = "https://launchpad.net/pygpgme";
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e2df6419e7a8..ea2039de56f2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -242,6 +242,7 @@ mapAliases {
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
   gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
   gpapi = throw "'gpapi' has been superseded by google-api-python-client"; # Added 2025-11-09
+  gpgme = gpg; # added 2026-06-26
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
   gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
   gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74221c76a412..2b504c70ae6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6688,7 +6688,7 @@ self: super: with self; {
     inherit (pkgs) libxc;
   };
 
-  gpgme = callPackage ../development/python-modules/gpgme { inherit (pkgs) gpgme; };
+  gpg = callPackage ../development/python-modules/gpg { inherit (pkgs) gpgme; };
 
   gphoto2 = callPackage ../development/python-modules/gphoto2 { };
 
