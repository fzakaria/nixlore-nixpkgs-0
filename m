From: "Peter Kaukov" <peter@kaukov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paramiko: enable versioning support
Date: Mon, 28 Sep 2026 18:54:29 +0000
Message-ID: <567979.patch.db3d6c40d841@nixpkgs.nixlore.dev>
In-Reply-To: <567979@nixpkgs.nixlore.dev>
References: <567979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567979/commits/db3d6c40d841e185aafce1afdb9a9d8fd81ea35e
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow packages such as sqlit-tui to use the version 3 of the
package which has working SSH tunneling support while allowing all the
other packages the build against the latest available/supported version.
---
 .../python-modules/paramiko/default.nix       | 92 +++++++++----------
 .../python-modules/paramiko/generic.nix       | 68 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +-
 3 files changed, 114 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/python-modules/paramiko/generic.nix

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index 5e99e2ce79d5..444f59a9b3e6 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -1,58 +1,48 @@
 {
-  lib,
-  bcrypt,
-  buildPythonPackage,
-  cryptography,
-  fetchFromGitHub,
-  icecream,
-  invoke,
-  pynacl,
-  pytest-relaxed,
-  pytestCheckHook,
-  setuptools,
+  callPackage,
+  fetchpatch,
+
+  # Dependencies for v3.5.1
+  gssapi,
+  mock,
+  pyasn1,
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "paramiko";
-  version = "5.0.0";
-  pyproject = true;
+let
+  mkParamiko = args: callPackage ./generic.nix args;
+in
+rec {
+  paramiko_3 = mkParamiko {
+    version = "3.5.1";
+    hash = "sha256-waaUZBXHxyKetDJw4dojzsuErVL2kh/D44b1X8Ysiyc=";
+
+    extraNativeCheckInputs = [
+      mock
+
+      # Also include the optional dependencies
+      gssapi
+      pyasn1
+    ];
+
+    patches = [
+      # Fix usage of dsa keys
+      # https://github.com/paramiko/paramiko/pull/1606/
+      (fetchpatch {
+        url = "https://github.com/paramiko/paramiko/commit/18e38b99f515056071fb27b9c1a4f472005c324a.patch";
+        hash = "sha256-bPDghPeLo3NiOg+JwD5CJRRLv2VEqmSx1rOF2Tf8ZDA=";
+      })
+    ];
+  };
 
-  src = fetchFromGitHub {
-    owner = "paramiko";
-    repo = "paramiko";
-    tag = finalAttrs.version;
+  paramiko_5 = mkParamiko {
+    version = "5.0.0";
     hash = "sha256-zzbM2oGaZ5jkIN7LyDGuMAKSpSmUwpBbup6MBVdTaXA=";
   };
 
-  build-system = [ setuptools ];
-
-  dependencies = [
-    bcrypt
-    cryptography
-    invoke
-    pynacl
-  ];
-
-  nativeCheckInputs = [
-    icecream
-    pytestCheckHook
-    pytest-relaxed
-  ];
-
-  pythonImportsCheck = [ "paramiko" ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    homepage = "https://github.com/paramiko/paramiko/";
-    changelog = "https://github.com/paramiko/paramiko/blob/${finalAttrs.src.tag}/sites/www/changelog.rst";
-    description = "Native Python SSHv2 protocol library";
-    license = lib.licenses.lgpl21Plus;
-    longDescription = ''
-      Library for making SSH2 connections (client or server). Emphasis is
-      on using SSH2 as an alternative to SSL for making secure connections
-      between python scripts. All major ciphers and hash methods are
-      supported. SFTP client and server mode are both supported too.
-    '';
-  };
-})
+  # Please make sure to update this alias to new major versions once they
+  # build successfully on all major platforms.
+  #
+  # Packages that depend on paramiko should generally use this unversioned
+  # alias.
+  paramiko = paramiko_5;
+}
diff --git a/pkgs/development/python-modules/paramiko/generic.nix b/pkgs/development/python-modules/paramiko/generic.nix
new file mode 100644
index 000000000000..ffa754d25ca7
--- /dev/null
+++ b/pkgs/development/python-modules/paramiko/generic.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  bcrypt,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  icecream,
+  invoke,
+  pynacl,
+  pytest-relaxed,
+  pytestCheckHook,
+  setuptools,
+
+  version,
+  hash ? "",
+  source ? fetchFromGitHub {
+    owner = "paramiko";
+    repo = "paramiko";
+    tag = version;
+    inherit hash;
+  },
+  patches ? [ ],
+  extraNativeCheckInputs ? [ ], # allow defining additional nativeCheckInputs, primarily used for paramiko_3
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "paramiko";
+
+  inherit version;
+  inherit patches;
+
+  src = source;
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bcrypt
+    cryptography
+    invoke
+    pynacl
+  ];
+
+  nativeCheckInputs = [
+    icecream
+    pytestCheckHook
+    pytest-relaxed
+  ]
+  ++ extraNativeCheckInputs;
+
+  pythonImportsCheck = [ "paramiko" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    homepage = "https://github.com/paramiko/paramiko/";
+    changelog = "https://github.com/paramiko/paramiko/blob/${finalAttrs.src.tag}/sites/www/changelog.rst";
+    description = "Native Python SSHv2 protocol library";
+    license = lib.licenses.lgpl21Plus;
+    longDescription = ''
+      Library for making SSH2 connections (client or server). Emphasis is
+      on using SSH2 as an alternative to SSL for making secure connections
+      between python scripts. All major ciphers and hash methods are
+      supported. SFTP client and server mode are both supported too.
+    '';
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef18a7b2f4d5..82c387fa3121 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13214,7 +13214,11 @@ self: super: with self; {
 
   parametrize-from-file = callPackage ../development/python-modules/parametrize-from-file { };
 
-  paramiko = callPackage ../development/python-modules/paramiko { };
+  inherit (callPackage ../development/python-modules/paramiko { })
+    paramiko_3
+    paramiko_5
+    paramiko
+    ;
 
   parfive = callPackage ../development/python-modules/parfive { };
 
