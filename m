From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 12:43:21 +0000
Message-ID: <456442.patch.1d88e96ad652@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/1d88e96ad652b0b08b82601fad44354aefe63b9b
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.75/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.76/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.77/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.78/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.79/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.80/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.81/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.82/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.83/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.84/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.85/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.0.86/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.1.0/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.2.0/CHANGES.rst
https://gitlab.com/yaal/canaille/-/blob/refs/tags/0.2.1/CHANGES.rst
---
 nixos/modules/services/security/canaille.nix |  4 +-
 pkgs/by-name/ca/canaille/package.nix         | 77 +++++++++++---------
 2 files changed, 43 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index cda274012743..e41c6f227739 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -40,7 +40,7 @@ let
       ++ old.optional-dependencies.otp
       ++ old.optional-dependencies.sms;
     makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
-      "--set CONFIG /etc/canaille/config.toml"
+      "--set CANAILLE_CONFIG /etc/canaille/config.toml"
       "--set SECRETS_DIR \"${secretsDir}\""
     ];
   });
@@ -303,7 +303,7 @@ in
       ];
       environment = {
         PYTHONPATH = "${pythonEnv}/${python.sitePackages}/";
-        CONFIG = "/etc/canaille/config.toml";
+        CANAILLE_CONFIG = "/etc/canaille/config.toml";
         SECRETS_DIR = secretsDir;
       };
       serviceConfig = commonServiceConfig // {
diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 780460c31d01..7d0c5a36a0dd 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -2,9 +2,9 @@
   lib,
   python3,
   fetchFromGitLab,
-  fetchpatch,
   openldap,
   nixosTests,
+  postgresql,
 }:
 
 let
@@ -12,55 +12,52 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "canaille";
-  version = "0.0.74";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "yaal";
     repo = "canaille";
     tag = version;
-    hash = "sha256-FL02ADM7rUU43XR71UWr4FLr/NeUau7zRwTMOSFm1T4=";
+    hash = "sha256-6Ksvl03HgpVQRhHtKWQwTrPBkaXcVWoejGaMFBAykHM=";
   };
 
-  patches = [
-    # https://gitlab.com/yaal/canaille/-/merge_requests/275
-    (fetchpatch {
-      url = "https://gitlab.com/yaal/canaille/-/commit/1c7fc8b1034a4423f7f46ad8adeced854910b702.patch";
-      hash = "sha256-fu7D010NG7yUChOve7HY3e7mm2c/UGpfcTAiTU8BnGg=";
-    })
-  ];
-
   build-system = with python.pkgs; [
     hatchling
     babel
     setuptools
   ];
 
-  dependencies =
-    with python.pkgs;
-    [
-      blinker
-      flask
-      flask-caching
-      flask-wtf
-      pydantic-settings
-      httpx
-      wtforms
-    ]
-    ++ sentry-sdk.optional-dependencies.flask;
+  dependencies = with python.pkgs; [
+    blinker
+    click
+    dramatiq
+    dramatiq-eager-broker
+    flask
+    flask-caching
+    flask-dramatiq
+    flask-session
+    flask-wtf
+    httpx
+    pydantic-settings
+    wtforms
+  ];
 
   nativeCheckInputs =
     with python.pkgs;
     [
       pytestCheckHook
+      postgresql
       coverage
       flask-webtest
       pyquery
       pytest-cov-stub
       pytest-httpserver
       pytest-lazy-fixtures
+      pytest-postgresql
       pytest-smtpd
       pytest-xdist
+      python-avatars
       scim2-tester
       slapd
       toml
@@ -68,13 +65,7 @@ python.pkgs.buildPythonApplication rec {
       time-machine
       pytest-scim2-server
     ]
-    ++ optional-dependencies.front
-    ++ optional-dependencies.oidc
-    ++ optional-dependencies.scim
-    ++ optional-dependencies.ldap
-    ++ optional-dependencies.postgresql
-    ++ optional-dependencies.otp
-    ++ optional-dependencies.sms;
+    ++ (lib.concatLists (builtins.attrValues optional-dependencies));
 
   postInstall = ''
     mkdir -p $out/etc/schema
@@ -87,17 +78,21 @@ python.pkgs.buildPythonApplication rec {
     export SBIN="${openldap}/bin"
     export SLAPD="${openldap}/libexec/slapd"
     export SCHEMA="${openldap}/etc/schema"
-
-    # Just use their example config for testing
-    export CONFIG=tests/app/fixtures/default-config.toml
   '';
 
+  disabledTests = [
+    # Tries to use DNS resolution
+    "test_send_new_email_error"
+    "test_send_test_email_ssl"
+  ];
+
   optional-dependencies = with python.pkgs; {
     front = [
       email-validator
       flask-babel
       flask-talisman
       flask-themer
+      isodate
       pycountry
       pytz
       tomlkit
@@ -108,10 +103,10 @@ python.pkgs.buildPythonApplication rec {
       joserfc
     ];
     scim = [
-      httpx
-      scim2-models
       authlib
+      httpx
       scim2-client
+      scim2-models
     ];
     ldap = [ python-ldap ];
     sentry = [ sentry-sdk ];
@@ -128,8 +123,18 @@ python.pkgs.buildPythonApplication rec {
       pillow
       qrcode
     ];
+    fido = [ webauthn ];
     sms = [ smpplib ];
-    server = [ hypercorn ];
+    captcha = [ captcha ];
+    server = [
+      asgiref
+      hypercorn
+      isodate
+      pydanclick
+      tomlkit
+    ];
+    redis = [ dramatiq ] ++ dramatiq.optional-dependencies.redis;
+    rabbitmq = [ dramatiq ] ++ dramatiq.optional-dependencies.rabbitmq;
   };
 
   passthru = {
