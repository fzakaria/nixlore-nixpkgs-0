From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] weblate: 5.17 -> 2026.6.1
Date: Mon, 15 Jun 2026 13:57:30 +0000
Message-ID: <531965.patch.5f796d0a6a85@nixpkgs.nixlore.dev>
In-Reply-To: <531965@nixpkgs.nixlore.dev>
References: <531965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531965/commits/5f796d0a6a852008528c624431052f5f3efa4362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.5
Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.6
Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.6.1
(cherry picked from commit 9a4c4ed4491c3cb90ac6032d6ea9dcf7a5e0f85d)
---
 pkgs/by-name/we/weblate/package.nix | 61 +++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 00ab7b20626d..d2c7f00cb18d 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -50,7 +50,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "weblate";
-  version = "5.17";
+  version = "2026.6.1";
   pyproject = true;
 
   outputs = [
@@ -62,11 +62,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${finalAttrs.version}";
-    hash = "sha256-+czdS1cICvm8esXxJG9BjzPTJExajxvDoRVH7f+t6lY=";
+    hash = "sha256-7dhEkU2sVIjMPPR/0U2sMFXG6bl8s5WDvw8MyZZhqNE=";
   };
 
   postPatch = ''
     sed -i 's|/bin/true|true|g' weblate/addons/example_pre.py
+
+    sed -i 's/"setuptools==.*"/"setuptools"/' pyproject.toml
+    sed -i 's/"translate-toolkit==.*"/"translate-toolkit"/' pyproject.toml
   '';
 
   build-system = with python3Packages; [ setuptools ];
@@ -93,27 +96,40 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ${manage} compress
     '';
 
-  pythonRelaxDeps = [
-    "requests"
-    "pygobject"
-    "certifi"
-    "hiredis"
-  ];
+  # Upstream pins all dependencies, so their version constraints are mostly meanningless,
+  # except for a few packages maintained by themselfes.
+  # https://github.com/WeblateOrg/weblate/issues/20003#issuecomment-4691837274
+  pythonRelaxDeps =
+    let
+      # Dependencies owned by Weblate that should always be in the exact version specified
+      coreDeps = [
+        "weblate-fonts"
+        "weblate-schemas"
+        "weblate-language-data"
+        "translation-finder"
+        "translate-toolkit"
+      ];
+    in
+    lib.concatMap (
+      p: if lib.elem p.pname coreDeps then [ ] else [ p.pname ]
+    ) finalAttrs.passthru.dependencies;
 
   dependencies =
     with python3Packages;
     [
       ahocorasick-rs
       altcha
+      argon2-cffi-bindings
+      argon2-cffi
       (toPythonModule (borgbackup.override { python3 = python; }))
       celery
       certifi
+      cffi
       charset-normalizer
       confusable-homoglyphs
       crispy-bootstrap5
       cryptography
       cssselect
-      cython
       cyrtranslit
       dateparser
       diff-match-patch
@@ -143,13 +159,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mistletoe
       nh3
       openpyxl
+      opentelemetry-exporter-otlp-proto-http
+      opentelemetry-instrumentation-celery
+      opentelemetry-instrumentation-django
+      opentelemetry-instrumentation-psycopg
+      opentelemetry-instrumentation-redis
+      opentelemetry-instrumentation-requests
+      opentelemetry-sdk
       packaging
       pillow
       pyaskalono
+      pyasn1
       pycairo
       pygments
       pygobject
       pyicumessageformat
+      pyjwt
+      pyopenssl
       pyparsing
       python-dateutil
       qrcode
@@ -165,6 +191,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       tesserocr
       translate-toolkit
       translation-finder
+      twisted
       unidecode
       urllib3
       user-agents
@@ -190,10 +217,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # Commented entries are not packaged yet
   optional-dependencies = with python3Packages; {
-    alibaba = [
-      aliyun-python-sdk-alimt
-      aliyun-python-sdk-core
-    ];
     amazon = [ boto3 ];
     # gelf = [ logging-gelf ];
     # gerrit = [ git-review ];
@@ -201,11 +224,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
       google-cloud-storage
       google-cloud-translate
     ];
+    google-errors = [
+      google-cloud-error-reporting
+    ];
     ldap = [ django-auth-ldap ];
     # mercurial = [ mercurial ];
-    openai = [ openai ];
     postgres = [ psycopg ];
-    saml = [ python3-saml ];
+    rollbar = [ rollbar ];
+    saml = [
+      python3-saml
+      xmlsec
+    ];
     # saml2idp = [ djangosaml2idp2 ];
     sphinx = [ sphinx ];
     # wllegal = [ wllegal ];
@@ -231,7 +260,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pytest-django
       pytest-xdist
       responses
-      respx
       selenium
       standardwebhooks
 
@@ -307,6 +335,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # Tries to resolve DNS
     "weblate/api/tests.py::ProjectAPITest::test_install_machinery"
+    "weblate/addons/tests.py::WebhooksAddonTest::test_form"
 
     # djangosaml2idp2 is not packaged yet
     "weblate/utils/tests/test_djangosaml2idp.py"
