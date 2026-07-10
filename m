From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] weblate: 2026.6.1 -> 2026.9.1
Date: Fri, 10 Jul 2026 13:54:43 +0000
Message-ID: <540351.patch.b613fe3675df@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/b613fe3675df18460b357f27b92b82b59669f7dc
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.9
https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.9.1
---
 nixos/modules/services/web-apps/weblate.nix |  4 -
 pkgs/by-name/we/weblate/package.nix         | 91 +++++++++++----------
 2 files changed, 46 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index f0a1e4b94fdc..418c0f3d08b9 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -44,8 +44,6 @@ let
     CACHE_DIR = f"{DATA_DIR}/cache"
     STATIC_ROOT = "${finalPackage.static}"
     MEDIA_ROOT = "/var/lib/weblate/media"
-    COMPRESS_ROOT = "${finalPackage.static}"
-    COMPRESS_OFFLINE = True
     DEBUG = False
 
     with open("${cfg.djangoSecretKeyFile}") as f:
@@ -127,8 +125,6 @@ let
   environment = {
     PYTHONPATH = "${settingsDir}:${pythonEnv}/${python.sitePackages}/";
     DJANGO_SETTINGS_MODULE = "settings";
-    # We run Weblate through gunicorn, so we can't utilise the env var set in the wrapper.
-    inherit (finalPackage) GI_TYPELIB_PATH;
   };
 
   # Packages needed at runtime
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 9785ff80051c..34f8533f3128 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -3,12 +3,6 @@
   python3,
   fetchFromGitHub,
   gettext,
-  pango,
-  harfbuzz,
-  librsvg,
-  gdk-pixbuf,
-  glib,
-  gobject-introspection,
   borgbackup,
   writeText,
   postgresqlTestHook,
@@ -34,24 +28,15 @@ let
     self = python;
     packageOverrides = _final: prev: {
       django = prev.django_6;
-      pygobject = prev.pygobject3;
     };
   };
   python3Packages = python.pkgs;
-
-  GI_TYPELIB_PATH = lib.makeSearchPathOutput "out" "lib/girepository-1.0" [
-    pango
-    harfbuzz
-    librsvg
-    gdk-pixbuf
-    glib
-    gobject-introspection
-  ];
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "weblate";
-  version = "2026.6.1";
+  version = "2026.9.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   outputs = [
     "out"
@@ -62,14 +47,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${finalAttrs.version}";
-    hash = "sha256-7dhEkU2sVIjMPPR/0U2sMFXG6bl8s5WDvw8MyZZhqNE=";
+    hash = "sha256-T28Qq4iAjm14Lj2i1+db9mpCw7BOSLNbygrbnuViI3U=";
   };
 
   postPatch = ''
-    sed -i 's|/bin/true|true|g' weblate/addons/example_pre.py
-
     sed -i 's/"setuptools==.*"/"setuptools"/' pyproject.toml
-    sed -i 's/"translate-toolkit==.*"/"translate-toolkit"/' pyproject.toml
+
+    substituteInPlace weblate/addons/example_pre.py \
+      --replace-fail "/bin/true" "true"
+
+    substituteInPlace weblate/vcs/git.py \
+      --replace-fail \
+        '_cmd: ClassVar[str] = "git"' \
+        '_cmd: ClassVar[str] = "${lib.getExe gitSVN}"'
   '';
 
   build-system = with python3Packages; [ setuptools ];
@@ -82,7 +72,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       staticSettings = writeText "static_settings.py" ''
         DEBUG = False
         STATIC_ROOT = os.environ["static"]
-        COMPRESS_OFFLINE = True
         # So we don't need postgres dependencies
         DATABASES = {}
       '';
@@ -93,7 +82,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       cat weblate/settings_example.py ${staticSettings} > weblate/settings_static.py
       ${manage} compilemessages
       ${manage} collectstatic --no-input
-      ${manage} compress
     '';
 
   # Upstream pins all dependencies, so their version constraints are mostly meaningless,
@@ -131,12 +119,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
       cryptography
       cssselect
       cyrtranslit
+      cysignals
       dateparser
       diff-match-patch
       disposable-email-domains
       django-appconf
       django-celery-beat
-      django-compressor
       django-cors-headers
       django-crispy-forms
       django-filter
@@ -154,8 +142,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       gitpython
       hiredis
       html2text
+      httpx2
+      idna
       jsonschema
       lxml
+      matplotlib
       mistletoe
       nh3
       openpyxl
@@ -170,9 +161,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pillow
       pyaskalono
       pyasn1
-      pycairo
       pygments
-      pygobject
       pyicumessageformat
       pyjwt
       pyopenssl
@@ -192,17 +181,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
       translate-toolkit
       translation-finder
       twisted
+      unicode-segmentation-rs
       unidecode
       urllib3
       user-agents
+      webauthn
       weblate-fonts
       weblate-language-data
       weblate-schemas
     ]
     ++ django.optional-dependencies.argon2
     ++ celery.optional-dependencies.redis
+    ++ django-filter.optional-dependencies.drf
     ++ drf-spectacular.optional-dependencies.sidecar
     ++ drf-standardized-errors.optional-dependencies.openapi
+    ++ httpx2.optional-dependencies.brotli
+    ++ httpx2.optional-dependencies.socks
+    ++ httpx2.optional-dependencies.zstd
     ++ translate-toolkit.optional-dependencies.chardet
     ++ translate-toolkit.optional-dependencies.fluent
     ++ translate-toolkit.optional-dependencies.ini
@@ -217,7 +212,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # Commented entries are not packaged yet
   optional-dependencies = with python3Packages; {
-    amazon = [ boto3 ];
+    amazon = [
+      boto3
+      # django-ses
+    ];
+    asgi = [ granian ];
     # gelf = [ logging-gelf ];
     # gerrit = [ git-review ];
     google = [
@@ -242,13 +241,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # zxcvbn = [ django-zxcvbn-password-validator ];
   };
 
-  # We don't just use wrapGAppsNoGuiHook because we need to expose GI_TYPELIB_PATH
-  env = {
-    inherit GI_TYPELIB_PATH;
-  };
-
-  makeWrapperArgs = [ "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\"" ];
-
   nativeCheckInputs =
     with python3Packages;
     [
@@ -305,27 +297,29 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ${python.pythonOnBuildForHost.interpreter} manage.py check
   '';
 
-  disabledTests = [
+  # Add carefully, a test failure could very well mean that a relaxed dependency is out of date.
+  disabledTestPaths = [
     # Tries to download things from GitHub
-    "test_ocr"
-    "test_ocr_backend"
-  ];
+    "weblate/screenshots/tests.py::ViewTest::test_ocr"
+    "weblate/screenshots/tests.py::ViewTest::test_ocr_backend"
 
-  disabledTestPaths = [
     # Probably network access?
+    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_all_events"
+    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_announcement"
+    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_bulk_changes"
     "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_component_scopes"
-    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_connection_error"
+    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_content_events"
     "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_invalid_response"
     "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_project_scopes"
     "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_site_wide_scope"
     "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_translation_added"
-    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_announcement"
-    "weblate/addons/tests.py::SlackWebhooksAddonsTest::test_bulk_changes"
+    "weblate/addons/tests.py::WebhooksAddonTest::test_all_events"
     "weblate/addons/tests.py::WebhooksAddonTest::test_announcement"
     "weblate/addons/tests.py::WebhooksAddonTest::test_bulk_changes"
     "weblate/addons/tests.py::WebhooksAddonTest::test_category_in_payload"
     "weblate/addons/tests.py::WebhooksAddonTest::test_component_scopes"
-    "weblate/addons/tests.py::WebhooksAddonTest::test_connection_error"
+    "weblate/addons/tests.py::WebhooksAddonTest::test_content_events"
+    "weblate/addons/tests.py::WebhooksAddonTest::test_form"
     "weblate/addons/tests.py::WebhooksAddonTest::test_invalid_response"
     "weblate/addons/tests.py::WebhooksAddonTest::test_project_scopes"
     "weblate/addons/tests.py::WebhooksAddonTest::test_site_wide_scope"
@@ -336,6 +330,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Tries to resolve DNS
     "weblate/api/tests.py::ProjectAPITest::test_install_machinery"
     "weblate/addons/tests.py::WebhooksAddonTest::test_form"
+    "weblate/trans/tests/test_component.py::ComponentValidationTest::test_github_app_clears_locked_push_fields"
+    "weblate/trans/tests/test_create.py::CreateTest::test_create_component_github_app_link_survives_discovery"
+    "weblate/trans/tests/test_create.py::CreateTest::test_create_component_existing_github_app_links_repository"
+    "weblate/vcs/tests/test_github_models.py::TestGitHubInstallationManager::test_github_repository_clone_uses_installation_token"
+    "weblate/trans/tests/test_settings.py::SettingsTest::test_github_app_component_settings_lock_push_settings"
+
+    # Doesn't respect our patched git path
+    "weblate/vcs/tests/test_apps.py::VCSChecksTest::test_builtin_required_commands"
+    "weblate/vcs/tests/test_vcs.py::RepositoryTest::test_popen_retry_does_not_duplicate_command"
 
     # djangosaml2idp2 is not packaged yet
     "weblate/utils/tests/test_djangosaml2idp.py"
@@ -346,8 +349,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   passthru = {
     inherit python;
-    # We need to expose this so weblate can work outside of calling its bin output
-    inherit GI_TYPELIB_PATH;
     tests = {
       inherit (nixosTests) weblate;
     };
