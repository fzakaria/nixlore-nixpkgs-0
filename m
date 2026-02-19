From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.python-kadmin-rs: 0.6.3 -> 0.7.0
Date: Thu, 19 Feb 2026 18:16:12 +0000
Message-ID: <492197.patch.f897d479aca8@nixpkgs.nixlore.dev>
In-Reply-To: <492197@nixpkgs.nixlore.dev>
References: <492197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492197/commits/f897d479aca87e8073f5ad2410b773512a3bea91
X-GitHub-Login: KoalaV2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-kadmin-rs/default.nix              | 55 ++++++++++++-------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 7694ed48dc34..35ccf09e80dc 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -5,56 +5,69 @@
   rustPlatform,
   pythonImportsCheckHook,
   buildPythonPackage,
-
-  cargo,
-  rustc,
   pkg-config,
-  sccache,
-  setuptools,
-  setuptools-rust,
-  setuptools-scm,
+  heimdal,
 }:
-
 buildPythonPackage rec {
   pname = "python-kadmin-rs";
-  version = "0.6.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authentik-community";
     repo = "kadmin-rs";
     rev = "kadmin/version/${version}";
-    hash = "sha256-ofoxgaTflem/QG/aQc6M5oxrUl/YoLHzDWlNyeVr0H8=";
+    hash = "sha256-7aRbpQblRFoCmuZJgm2mrGoUNL0BBcIpzlKblCnHVPc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-mSwuR8TCljPYgVhguZiu2fXprCl+IEyZxE7ML+FBI98=";
+    hash = "sha256-dzTcB5GfeUbgikznq4YFEzZ75z0zvz4I1/+5UCQ0e2o=";
   };
 
+  # The include directories of krb5 and heimdal contain overlapping paths.
+  # Only add one and set the other required paths via environment variables.
   buildInputs = [
     pkgs.krb5
   ];
 
+  env = {
+    KADMIN_MIT_CLIENT_INCLUDES = "${pkgs.krb5.dev}/include";
+    KADMIN_MIT_SERVER_INCLUDES = "${pkgs.krb5.dev}/include";
+    KADMIN_HEIMDAL_CLIENT_INCLUDES = "${heimdal.dev}/include";
+    KADMIN_HEIMDAL_SERVER_INCLUDES = "${heimdal.dev}/include";
+    KADMIN_MIT_CLIENT_KRB5_CONFIG = "${pkgs.krb5.dev}/bin/krb5-config";
+    KADMIN_MIT_SERVER_KRB5_CONFIG = "${pkgs.krb5.dev}/bin/krb5-config";
+    KADMIN_HEIMDAL_CLIENT_KRB5_CONFIG = "${heimdal.dev}/bin/krb5-config";
+    KADMIN_HEIMDAL_SERVER_KRB5_CONFIG = "${heimdal.dev}/bin/krb5-config";
+
+    K5TEST_MIT_KDB5_UTIL = "${pkgs.krb5}/bin/kdb5_util";
+    K5TEST_MIT_KRB5KDC = "${pkgs.krb5}/bin/krb5kdc";
+    K5TEST_MIT_KADMIN = "${pkgs.krb5}/bin/kadmin";
+    K5TEST_MIT_KADMIN_LOCAL = "${pkgs.krb5}/bin/kadmin.local";
+    K5TEST_MIT_KADMIND = "${pkgs.krb5}/bin/kadmind";
+    K5TEST_MIT_KPROP = "${pkgs.krb5}/bin/kprop";
+    K5TEST_MIT_KINIT = "${pkgs.krb5}/bin/kinit";
+    K5TEST_MIT_KLIST = "${pkgs.krb5}/bin/klist";
+
+    K5TEST_HEIMDAL_KDC = "${heimdal}/libexec/kdc";
+    K5TEST_HEIMDAL_KADMIN = "${heimdal}/bin/kadmin";
+    K5TEST_HEIMDAL_KADMIND = "${heimdal}/libexec/kadmind";
+    K5TEST_HEIMDAL_KINIT = "${heimdal}/bin/kinit";
+    K5TEST_HEIMDAL_KLIST = "${heimdal}/bin/klist";
+    K5TEST_HEIMDAL_KTUTIL = "${heimdal}/bin/ktutil";
+  };
+
   nativeBuildInputs = [
-    sccache
     pkg-config
     pythonImportsCheckHook
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
-    cargo
-    rustc
-  ];
-
-  build-system = [
-    setuptools
-    setuptools-rust
-    setuptools-scm
+    rustPlatform.maturinBuildHook
   ];
 
   pythonImportsCheck = [
     "kadmin"
-    "kadmin_local"
   ];
 
   meta = {
