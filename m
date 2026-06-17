From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.python-augeas: rename from augeas
Date: Wed, 17 Jun 2026 20:51:25 +0000
Message-ID: <532778.patch.20382e39add4@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/20382e39add419d95c24492106f299c97825be8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is python-augeas.
---
 pkgs/by-name/fr/freeipa/package.nix           |  2 +-
 .../kn/knot-resolver-manager_6/package.nix    |  2 +-
 .../python-modules/augeas/default.nix         | 46 -------------------
 .../python-modules/python-augeas/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 6 files changed, 51 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/augeas/default.nix
 create mode 100644 pkgs/development/python-modules/python-augeas/default.nix

diff --git a/pkgs/by-name/fr/freeipa/package.nix b/pkgs/by-name/fr/freeipa/package.nix
index 6813e656de96..87de4728e992 100644
--- a/pkgs/by-name/fr/freeipa/package.nix
+++ b/pkgs/by-name/fr/freeipa/package.nix
@@ -60,7 +60,7 @@ let
     yubico
     setuptools
     jinja2
-    augeas
+    python-augeas
     samba
     ifaddr
   ];
diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index cb449cb1df97..997daf3861bc 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -77,7 +77,7 @@ python3Packages.buildPythonPackage {
 
   doCheck = python3Packages.stdenv.hostPlatform.isLinux; # maybe in future
   nativeCheckInputs = with python3Packages; [
-    augeas
+    python-augeas
     dnspython
     lief
     pytestCheckHook
diff --git a/pkgs/development/python-modules/augeas/default.nix b/pkgs/development/python-modules/augeas/default.nix
deleted file mode 100644
index 1f0bb2cb80d2..000000000000
--- a/pkgs/development/python-modules/augeas/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  unittestCheckHook,
-  pkg-config,
-  augeas,
-  cffi,
-  pkgs, # for libxml2
-  setuptools,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "augeas";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "hercules-team";
-    repo = "python-augeas";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Lq8ckra3sqN38zo1d5JsEq6U5TtLKRmqysoWNwR9J9A=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    augeas
-    pkgs.libxml2
-  ];
-
-  dependencies = [ cffi ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  pythonImportsCheck = [ "augeas" ];
-
-  meta = {
-    changelog = "https://github.com/hercules-team/python-augeas/releases/tag/v${finalAttrs.version}";
-    description = "Pure python bindings for augeas";
-    homepage = "https://github.com/hercules-team/python-augeas";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/python-modules/python-augeas/default.nix b/pkgs/development/python-modules/python-augeas/default.nix
new file mode 100644
index 000000000000..8a89fd4d5292
--- /dev/null
+++ b/pkgs/development/python-modules/python-augeas/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  unittestCheckHook,
+  pkg-config,
+  augeas,
+  cffi,
+  pkgs, # for libxml2
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "python-augeas";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hercules-team";
+    repo = "python-augeas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lq8ckra3sqN38zo1d5JsEq6U5TtLKRmqysoWNwR9J9A=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    augeas
+    pkgs.libxml2
+  ];
+
+  dependencies = [ cffi ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "augeas" ];
+
+  meta = {
+    changelog = "https://github.com/hercules-team/python-augeas/releases/tag/v${finalAttrs.version}";
+    description = "Pure python bindings for augeas";
+    homepage = "https://github.com/hercules-team/python-augeas";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 824f686e868c..2b2006b9bf78 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -107,6 +107,7 @@ mapAliases {
   atsim_potentials = throw "'atsim_potentials' has been renamed to/replaced by 'atsim-potentials'"; # Converted to throw 2025-10-29
   aubio = throw "'aubio' only direct user LedFX switched to a fork named 'aubio-ledfx', hence the aubio package has been replaced."; # Added 2026-04-20
   audio-metadata = throw "'audio-metadata' has been removed as it's unmaintained since 2020"; # Added 2026-03-12
+  augeas = python-augeas; # added 2026-06-18
   autotrash = throw "'autotrash' has been renamed to/replaced by 'super.pkgs.autotrash'"; # Converted to throw 2025-10-29
   av_13 = throw "'av_13' has been renamed to/replaced by 'av'"; # Added 2026-02-01
   avion = throw "'avion' has been removed since it depended on the unmaintained bluepy library"; # Added 2026-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39d190de381b..4e382b9ef8ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1569,8 +1569,6 @@ self: super: with self; {
       ;
   };
 
-  augeas = callPackage ../development/python-modules/augeas { inherit (pkgs) augeas; };
-
   augmax = callPackage ../development/python-modules/augmax { };
 
   auroranoaa = callPackage ../development/python-modules/auroranoaa { };
@@ -16297,6 +16295,8 @@ self: super: with self; {
 
   python-arango = callPackage ../development/python-modules/python-arango { };
 
+  python-augeas = callPackage ../development/python-modules/python-augeas { inherit (pkgs) augeas; };
+
   python-avatars = callPackage ../development/python-modules/python-avatars { };
 
   python-awair = callPackage ../development/python-modules/python-awair { };
