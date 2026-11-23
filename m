From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.passlib: 1.9.4 -> 1.9.5
Date: Mon, 23 Nov 2026 19:47:30 +0000
Message-ID: <592231.patch.a8a47957373e@nixpkgs.nixlore.dev>
In-Reply-To: <592231@nixpkgs.nixlore.dev>
References: <592231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592231/commits/a8a47957373e12adac80be5a0edcd2d2800f64c3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also removes python3Packages.libpass because the passlib project on
PyPI was replaced with the one formerly known as libpass.

Diff: https://github.com/notypecheck/passlib/compare/1.9.4...1.9.5

Changelog: https://github.com/notypecheck/passlib/blob/1.9.5/CHANGELOG.md
---
 pkgs/by-name/oc/octoprint/package.nix         |  2 +-
 pkgs/by-name/ra/radicale/package.nix          | 10 ++-
 .../python-modules/flask-security/default.nix |  7 +-
 .../python-modules/libpass/default.nix        | 66 -------------------
 .../python-modules/passlib/default.nix        | 59 ++++++++++++++---
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 7 files changed, 65 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/development/python-modules/libpass/default.nix

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index c29e9562a99b..4157016315db 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -103,7 +103,7 @@ let
               flask-login
               flask-limiter
               frozendict
-              libpass
+              passlib
               limits
               markdown
               markupsafe
diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 977c43676aa5..d6ca3a01dfdf 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -22,19 +22,23 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  pythonRemoveDeps = [
+    "libpass" # replaced with passlib
+  ];
+
   dependencies =
     with python3.pkgs;
     [
       defusedxml
-      libpass
+      passlib
       vobject
       pika
       requests
       ldap3
       python-pam
     ]
-    ++ libpass.optional-dependencies.argon2
-    ++ libpass.optional-dependencies.bcrypt;
+    ++ passlib.optional-dependencies.argon2
+    ++ passlib.optional-dependencies.bcrypt;
 
   optional-dependencies = {
     h2 = [ python3.pkgs.hypercorn ];
diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 70f7f543996c..e441924753d7 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -31,7 +31,6 @@
   flask-login,
   flask-principal,
   flask-wtf,
-  libpass,
   markupsafe,
   passlib,
   importlib-resources,
@@ -63,6 +62,10 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRemoveDeps = [
+    "libpass" # replaced with passlib
+  ];
+
   dependencies = [
     email-validator
     flask
@@ -70,7 +73,7 @@ buildPythonPackage rec {
     flask-principal
     flask-wtf
     markupsafe
-    libpass
+    passlib
     wtforms
   ];
 
diff --git a/pkgs/development/python-modules/libpass/default.nix b/pkgs/development/python-modules/libpass/default.nix
deleted file mode 100644
index c8806da2fd71..000000000000
--- a/pkgs/development/python-modules/libpass/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  argon2-cffi,
-  bcrypt,
-  buildPythonPackage,
-  cryptography,
-  fetchFromGitHub,
-  hatchling,
-  lib,
-  pytest-archon,
-  pytest-xdist,
-  pytestCheckHook,
-  typing-extensions,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "libpass";
-  version = "1.9.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "notypecheck";
-    repo = "passlib";
-    tag = finalAttrs.version;
-    hash = "sha256-d+iBTJrUzzLXAnbIJ56NHg8dZrv7Qd3ikNWOhXBiUzM=";
-  };
-
-  build-system = [ hatchling ];
-
-  optional-dependencies = {
-    argon2 = [ argon2-cffi ];
-    bcrypt = [ bcrypt ];
-    totp = [ cryptography ];
-  };
-
-  nativeCheckInputs = [
-    pytest-archon
-    pytest-xdist
-    pytestCheckHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  pythonImportsCheck = [ "passlib" ];
-
-  disabledTestPaths = [
-    # https://github.com/notypecheck/passlib/issues/18
-    "tests/test_handlers_bcrypt.py::bcrypt_bcrypt_test::test_70_hashes"
-    "tests/test_handlers_bcrypt.py::bcrypt_bcrypt_test::test_77_fuzz_input"
-    "tests/test_handlers_django.py::django_bcrypt_test::test_77_fuzz_input"
-    "tests/test_handlers_bcrypt.py::bcrypt_bcrypt_test::test_secret_w_truncate_size"
-    "tests/test_handlers_django.py::django_bcrypt_test::test_secret_w_truncate_size"
-  ];
-
-  disabledTests = [
-    # timing sensitive
-    "test_dummy_verify"
-    "test_encrypt_cost_timing"
-  ];
-
-  meta = {
-    changelog = "https://github.com/notypecheck/passlib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Comprehensive password hashing framework supporting over 30 schemes";
-    homepage = "https://github.com/notypecheck/passlib";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index a835196935f8..390d68f13336 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -1,14 +1,57 @@
 {
-  libpass,
-  mkPythonMetaPackage,
+  argon2-cffi,
+  bcrypt,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pytest-archon,
+  pytest-xdist,
+  pytestCheckHook,
+  typing-extensions,
 }:
 
-mkPythonMetaPackage {
+buildPythonPackage (finalAttrs: {
   pname = "passlib";
-  inherit (libpass) version;
-  dependencies = [ libpass ];
-  optional-dependencies = libpass.optional-dependencies or { };
+  version = "1.9.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "notypecheck";
+    repo = "passlib";
+    tag = finalAttrs.version;
+    hash = "sha256-ALXjKFnejhopHI3I3MOk9o5NNLeP3KI2sJVgKa5R9zs=";
+  };
+
+  build-system = [ hatchling ];
+
+  optional-dependencies = {
+    argon2 = [ argon2-cffi ];
+    bcrypt = [ bcrypt ];
+    totp = [ cryptography ];
+  };
+
+  nativeCheckInputs = [
+    pytest-archon
+    pytest-xdist
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "passlib" ];
+
+  disabledTests = [
+    # timing sensitive
+    "test_dummy_verify"
+    "test_encrypt_cost_timing"
+  ];
+
   meta = {
-    inherit (libpass.meta) changelog description homepage;
+    changelog = "https://github.com/notypecheck/passlib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Comprehensive password hashing framework supporting over 30 schemes";
+    homepage = "https://github.com/notypecheck/passlib";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..29cce3c7bddc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -410,6 +410,7 @@ mapAliases {
   libclang = clang; # added 2026-06-18
   libgpiod = gpiod; # added 2026-03-30
   libparse-python = lib.warnOnInstantiate "'libparse-python' has been renamed to 'lln-libparse'" lln-libparse; # Added 2026-11-01
+  libpass = passlib; # added 2026-11-23
   libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
   libvirt = libvirt-python; # added 2026-07-20
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..2c89387bcd2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9863,8 +9863,6 @@ self: super: with self; {
     }
   );
 
-  libpass = callPackage ../development/python-modules/libpass { };
-
   libpcap = callPackage ../development/python-modules/libpcap {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
   };
