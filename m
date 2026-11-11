From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] icosa-gallery: 0-unstable-2026-01-15 -> 0-unstable-2026-11-04
Date: Wed, 11 Nov 2026 18:15:34 +0000
Message-ID: <586836.patch.93a1f7a8c7fc@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/93a1f7a8c7fc85a42d65aff5687b3781559f9121
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/icosa-gallery: switch to uvicorn

nixosTests.icosa-gallery: add interactive port forwarding
---
 .../services/web-apps/icosa-gallery.nix       |  6 +-
 nixos/tests/web-apps/icosa-gallery.nix        | 33 ++++++++--
 ...0001-Fix-django-ninja-removed-Config.patch | 55 ++++++++++++++++
 pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch  |  2 +-
 .../ic/icosa-gallery/django-admin-tools.nix   | 35 -----------
 .../ic/icosa-gallery/django-constance.nix     | 51 ---------------
 .../ic/icosa-gallery/django-honeypot.nix      | 41 ------------
 .../django-simple-math-captcha.nix            | 33 ----------
 .../ic/icosa-gallery/ixxy-email-logger.nix    | 36 -----------
 pkgs/by-name/ic/icosa-gallery/package.nix     | 62 +++++++++----------
 10 files changed, 115 insertions(+), 239 deletions(-)
 create mode 100644 pkgs/by-name/ic/icosa-gallery/0001-Fix-django-ninja-removed-Config.patch
 delete mode 100644 pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
 delete mode 100644 pkgs/by-name/ic/icosa-gallery/django-constance.nix
 delete mode 100644 pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
 delete mode 100644 pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
 delete mode 100644 pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix

diff --git a/nixos/modules/services/web-apps/icosa-gallery.nix b/nixos/modules/services/web-apps/icosa-gallery.nix
index 29ff8491e160..8b9cea6e915f 100644
--- a/nixos/modules/services/web-apps/icosa-gallery.nix
+++ b/nixos/modules/services/web-apps/icosa-gallery.nix
@@ -72,7 +72,6 @@ in
 
         networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
 
-        # https://docs.gunicorn.org/en/stable/deploy.html#systemd
         systemd.services.icosa-gallery = {
           description = "Icosa Gallery";
           wantedBy = [ "multi-user.target" ];
@@ -86,12 +85,11 @@ in
           // cfg.settings;
 
           serviceConfig = {
-            Type = "notify";
-            NotifyAccess = "main";
+            Type = "exec";
             DynamicUser = true;
             StateDirectory = "icosa-gallery";
             WorkingDirectory = "/var/lib/icosa-gallery";
-            ExecStart = "${cfg.package}/opt/icosa-gallery/gunicorn django_project.wsgi:application --bind ${cfg.host}:${toString cfg.port} --timeout 900";
+            ExecStart = "${cfg.package}/opt/icosa-gallery/uvicorn django_project.asgi:application --host ${cfg.host} --port ${toString cfg.port} --lifespan off";
             ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -s HUP $MAINPID";
             KillMode = "mixed";
             TimeoutStopSec = "5";
diff --git a/nixos/tests/web-apps/icosa-gallery.nix b/nixos/tests/web-apps/icosa-gallery.nix
index 677f6516f8b5..d900afb61947 100644
--- a/nixos/tests/web-apps/icosa-gallery.nix
+++ b/nixos/tests/web-apps/icosa-gallery.nix
@@ -8,18 +8,20 @@
     {
       services.icosa-gallery = {
         enable = true;
+        enableLocalDB = true;
         openFirewall = true;
+        host = "0.0.0.0";
         port = 8080;
-        enableLocalDB = true;
         settings = {
-          # Do *NOT* do this in production!
+          # Do *NOT* do this in production, use https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes, eg. sops-nix
           POSTGRES_PASSWORD = "icosa-gallery";
-          DJANGO_SECRET_KEY = "g3tu0@_-fvhdn&p09mv)x9+x6^7q58&&r9l*k61k-m2f72j&z";
-          JWT_SECRET_KEY = "sd2k+@tt0x22_))w9wtv(h1278bc#mkd7jna5nannws(4vr^7";
+          DJANGO_SECRET_KEY = "SnakeOilKEY";
+          JWT_SECRET_KEY = "SnakeOilKEY2";
 
           DJANGO_DISABLE_CACHE = "1";
           DEPLOYMENT_NO_SSL = "1";
           DEPLOYMENT_ENV = "local";
+          DEPLOYMENT_HOST_WEB = "localhost:8080";
         };
       };
 
@@ -40,4 +42,27 @@
       machine.wait_for_open_port(${port})
       machine.succeed("curl -v http://localhost:${port} >&2")
     '';
+
+  # Debug interactively with:
+  # - nix-build -A nixosTests.icosa-gallery.driverInteractive
+  # - ./result/bin/nixos-test-driver
+  # - run_tests()
+  interactive.sshBackdoor.enable = true;
+  interactive.nodes.machine =
+    { config, ... }:
+    let
+      port = config.services.icosa-gallery.port;
+    in
+    {
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          host.port = port;
+          guest.port = port;
+        }
+      ];
+
+      # forwarded ports need to be accessible
+      networking.firewall.enable = false;
+    };
 }
diff --git a/pkgs/by-name/ic/icosa-gallery/0001-Fix-django-ninja-removed-Config.patch b/pkgs/by-name/ic/icosa-gallery/0001-Fix-django-ninja-removed-Config.patch
new file mode 100644
index 000000000000..e38f390ba40b
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/0001-Fix-django-ninja-removed-Config.patch
@@ -0,0 +1,55 @@
+From 73dd959b5ef31b0077b7c4029a0fae8ee8afd8ac Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Tue, 24 Mar 2026 03:25:06 +0530
+Subject: [PATCH] Fix django-ninja removed Config
+
+See https://github.com/icosa-foundation/icosa-gallery/pull/200
+Removed in django-ninja 1.5.0 https://github.com/vitalik/django-ninja/pull/1528
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ icosa/api/schema.py | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/icosa/api/schema.py b/icosa/api/schema.py
+index 850f7462..b6bbd3c0 100644
+--- a/icosa/api/schema.py
++++ b/icosa/api/schema.py
+@@ -149,9 +149,9 @@ class AssetSchema(ModelSchema):
+     presentationParams: Optional[dict] = Field(None, alias=("presentation_params"))
+     formats: List[AssetFormat]
+ 
+-    class Config(Schema.Config):
++    class Meta:
+         model = Asset
+-        model_fields = ["url", "license"]
++        fields = ["url", "license"]
+ 
+     @staticmethod
+     def resolve_name(obj, context):
+@@ -238,9 +238,9 @@ class AssetSchemaPrivate(AssetSchema):
+ 
+ 
+ class AssetStateSchema(ModelSchema):
+-    class Config(Schema.Config):
++    class Meta:
+         model = Asset
+-        model_fields = ["state"]
++        fields = ["state"]
+ 
+ 
+ class AssetPatchData(Schema):
+@@ -329,9 +329,9 @@ class AssetCollectionSchema(ModelSchema):
+         root_url = request.build_absolute_uri("/").rstrip("/")
+         return f"{root_url}{reverse_lazy('icosa:api:asset_collection_list')}/{obj.url}"
+ 
+-    class Config(Schema.Config):
++    class Meta:
+         model = AssetCollection
+-        model_fields = [
++        fields = [
+             "url",
+             "name",
+             "description",
+-- 
+2.53.0
diff --git a/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch b/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
index 1a3e84a78d28..b9b3d4c90b9e 100644
--- a/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
+++ b/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
@@ -1,6 +1,6 @@
 --- a/django_project/settings.py
 +++ b/django_project/settings.py
-@@ -12,7 +12,7 @@
+@@ -15,7 +15,7 @@
  from botocore.client import Config as BotoConfig
  
  # Build paths inside the project like this: BASE_DIR / 'subdir'.
diff --git a/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix b/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
deleted file mode 100644
index 7290d34ee75f..000000000000
--- a/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-
-  buildPythonPackage,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "django-admin-tools";
-  version = "0.9.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-admin-tools";
-    repo = "django-admin-tools";
-    tag = finalAttrs.version;
-    hash = "sha256-Ul+XEAiemDj26lQpJqBV+pxxhUui1YXZkkxO6wPhEOY=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "admin_tools"
-  ];
-
-  meta = {
-    description = "Collection of extensions and tools for the Django administration interface";
-    homepage = "https://github.com/django-admin-tools/django-admin-tools";
-    license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
-  };
-})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-constance.nix b/pkgs/by-name/ic/icosa-gallery/django-constance.nix
deleted file mode 100644
index 558fc50efedb..000000000000
--- a/pkgs/by-name/ic/icosa-gallery/django-constance.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-
-  buildPythonPackage,
-  django,
-  redis,
-  setuptools,
-  setuptools-scm,
-  wheel,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "django-constance";
-  version = "4.3.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jazzband";
-    repo = "django-constance";
-    tag = finalAttrs.version;
-    hash = "sha256-fs4P4lk6K5eceQ82o7/mW1JLgfuTR0k4799X0VWnG54=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-    wheel
-  ];
-
-  dependencies = [
-    django
-  ];
-
-  optional-dependencies = {
-    redis = [
-      redis
-    ];
-  };
-
-  pythonImportsCheck = [
-    "constance"
-  ];
-
-  meta = {
-    description = "Dynamic Django settings";
-    homepage = "https://github.com/jazzband/django-constance";
-    license = lib.licenses.bsd3;
-    teams = with lib.teams; [ ngi ];
-  };
-})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix b/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
deleted file mode 100644
index e876573dc34c..000000000000
--- a/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  fetchFromGitea,
-  lib,
-
-  buildPythonPackage,
-  django,
-  hatchling,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "django-honeypot";
-  version = "1.3.0";
-  pyproject = true;
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "jpt";
-    repo = "django-honeypot";
-    tag = finalAttrs.version;
-    hash = "sha256-8j1/p+GD8ac+y/TT2K6SvJAYogAX3QC12LExt/nJeYk=";
-  };
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    django
-  ];
-
-  pythonImportsCheck = [
-    "honeypot"
-  ];
-
-  meta = {
-    description = "Django honeypot field utilities";
-    homepage = "https://codeberg.org/jpt/django-honeypot";
-    license = lib.licenses.bsd2;
-    teams = with lib.teams; [ ngi ];
-  };
-})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix b/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
deleted file mode 100644
index 27ee80fab296..000000000000
--- a/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  fetchPypi,
-  lib,
-
-  buildPythonPackage,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "django-simple-math-captcha";
-  version = "2.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-U2OkdU2tRhsiMkZoAy4IQi3Jpe9hHTWVD9Pakqh9GtM=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "simplemathcaptcha"
-  ];
-
-  meta = {
-    description = "Math field/widget captcha for Django forms";
-    homepage = "https://github.com/alsoicode/django-simple-math-captcha";
-    license = lib.licenses.asl20;
-    teams = with lib.teams; [ ngi ];
-  };
-})
diff --git a/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix b/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix
deleted file mode 100644
index 337b450bf12f..000000000000
--- a/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-
-  buildPythonPackage,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "ixxy-email-logger";
-  version = "0-unstable-2025-08-28";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Ixxy-Open-Source";
-    repo = "ixxy-email-logger";
-    rev = "da4671eebfdd8782b3c274bb095230065bd3ca59";
-    hash = "sha256-OSecCqHpMx+xSSz5cdydFXIDRuzFxfwLG6tnwZF+gAg=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "email_logger"
-  ];
-
-  meta = {
-    description = "Email logger";
-    branch = "feature/django4";
-    homepage = "https://github.com/Ixxy-Open-Source/ixxy-email-logger";
-    license = lib.licenses.asl20;
-    teams = with lib.teams; [ ngi ];
-  };
-}
diff --git a/pkgs/by-name/ic/icosa-gallery/package.nix b/pkgs/by-name/ic/icosa-gallery/package.nix
index d52b28599135..bd112b327c52 100644
--- a/pkgs/by-name/ic/icosa-gallery/package.nix
+++ b/pkgs/by-name/ic/icosa-gallery/package.nix
@@ -1,81 +1,71 @@
 {
-  fetchFromGitHub,
   lib,
+  fetchFromGitHub,
   makeWrapper,
-  python3,
+  nixosTests,
+  python3Packages,
 }:
-let
-  python3' = python3.override {
-    packageOverrides = final: prev: {
-      django = final.django_5;
-      django-admin-tools = final.callPackage ./django-admin-tools.nix { };
-      django-constance = final.callPackage ./django-constance.nix { };
-      django-honeypot = final.callPackage ./django-honeypot.nix { };
-      django-simple-math-captcha = final.callPackage ./django-simple-math-captcha.nix { };
-      ixxy-email-logger = final.callPackage ./ixxy-email-logger.nix { };
-    };
-  };
-  python3Packages = python3'.pkgs;
-in
+
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "icosa-gallery";
-  version = "0-unstable-2026-01-15";
+  version = "0-unstable-2026-11-04";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "icosa-foundation";
     repo = "icosa-gallery";
-    rev = "2fc0fe9505f682b8c11f1b282355790c7eb78e0c";
-    hash = "sha256-w/PF/65eIkg9OgIzWw8VEGKVuepEf8C/xXjeyiLzH+I=";
+    rev = "d070c1aa199535b6755eb230e805552d2e4c96e7";
+    hash = "sha256-f8cl03eGI0fyYKjSvd1p5OUWw8mH1ohHsQwpHyB/lsM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/django";
 
   patches = [
     ./BASE_DIR.patch
+    # See https://github.com/icosa-foundation/icosa-gallery/pull/200
+    ./0001-Fix-django-ninja-removed-Config.patch
   ];
 
   dependencies =
     with python3Packages;
     [
-      django-admin-tools
-      django-constance
-      django-honeypot
-      django-simple-math-captcha
-      ixxy-email-logger
-
       b2sdk
       bcrypt
       boto3
       botocore
+      django
+      django-async-extensions
       django-autocomplete-light
       django-axes
       django-compressor
+      django-constance
       django-cors-headers
       django-debug-toolbar
       django-extensions
-      django-ratelimit
-      django-redis
+      django-honeypot
       django-import-export
       django-libsass
       django-maintenance-mode
       django-ninja
-      django-silk
+      django-ratelimit
+      django-redis
+      django-simple-math-captcha
       django-storages
-      django
-      gevent
-      gunicorn
+      enforced-permissions
       huey
       ijson
+      ixxy-email-logger
       passlib
       pillow
-      psycopg2
+      psycopg
+      psycopg-pool
       pydantic
       pyjwt
       python-magic
       requests
       s3transfer
       sentry-sdk
+      uvicorn
     ]
     ++ django-import-export.optional-dependencies.all
     ++ pydantic.optional-dependencies.email
@@ -91,12 +81,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/opt/icosa-gallery
-    cp -r django_project icosa $out/opt/icosa-gallery
+    cp -r django_project icosa gunicorn_config $out/opt/icosa-gallery
 
     mkdir -p $out/bin
     cp -r manage.py $out/bin/icosa-gallery
 
-    ln -s ${lib.getExe python3Packages.gunicorn} $out/opt/icosa-gallery/gunicorn
+    ln -s ${lib.getExe python3Packages.uvicorn} $out/opt/icosa-gallery/uvicorn
 
     runHook postInstall
   '';
@@ -110,10 +100,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pythonPath = python3Packages.makePythonPath finalAttrs.finalPackage.dependencies;
     in
     ''
-      wrapProgram $out/opt/icosa-gallery/gunicorn \
+      wrapProgram $out/opt/icosa-gallery/uvicorn \
         --prefix PYTHONPATH : "$out/opt/icosa-gallery:${pythonPath}"
     '';
 
+  passthru.tests = {
+    inherit (nixosTests) icosa-gallery;
+  };
+
   meta = {
     description = "3D model hosting solution";
     homepage = "https://github.com/icosa-foundation/icosa-gallery";
