From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] icosa-gallery: init at 0-unstable-2026-01-15
Date: Wed, 11 Nov 2026 18:15:32 +0000
Message-ID: <586836.patch.5119821e877c@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/5119821e877c6f528439ba7b764c5fc8dc2ec66e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch  |  11 ++
 .../ic/icosa-gallery/django-admin-tools.nix   |  35 +++++
 .../ic/icosa-gallery/django-constance.nix     |  51 +++++++
 .../ic/icosa-gallery/django-honeypot.nix      |  41 ++++++
 .../django-simple-math-captcha.nix            |  33 +++++
 .../ic/icosa-gallery/ixxy-email-logger.nix    |  36 +++++
 pkgs/by-name/ic/icosa-gallery/package.nix     | 124 ++++++++++++++++++
 7 files changed, 331 insertions(+)
 create mode 100644 pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
 create mode 100644 pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
 create mode 100644 pkgs/by-name/ic/icosa-gallery/django-constance.nix
 create mode 100644 pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
 create mode 100644 pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
 create mode 100644 pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix
 create mode 100644 pkgs/by-name/ic/icosa-gallery/package.nix

diff --git a/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch b/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
new file mode 100644
index 000000000000..1a3e84a78d28
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/BASE_DIR.patch
@@ -0,0 +1,11 @@
+--- a/django_project/settings.py
++++ b/django_project/settings.py
+@@ -12,7 +12,7 @@
+ from botocore.client import Config as BotoConfig
+ 
+ # Build paths inside the project like this: BASE_DIR / 'subdir'.
+-BASE_DIR = Path(__file__).resolve().parent.parent
++BASE_DIR = os.environ.get("BASE_DIR", Path(__file__).resolve().parent.parent)
+ if os.environ.get("DJANGO_DISABLE_CACHE"):
+     CACHES = {
+         "default": {
diff --git a/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix b/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
new file mode 100644
index 000000000000..7290d34ee75f
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/django-admin-tools.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-admin-tools";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-admin-tools";
+    repo = "django-admin-tools";
+    tag = finalAttrs.version;
+    hash = "sha256-Ul+XEAiemDj26lQpJqBV+pxxhUui1YXZkkxO6wPhEOY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "admin_tools"
+  ];
+
+  meta = {
+    description = "Collection of extensions and tools for the Django administration interface";
+    homepage = "https://github.com/django-admin-tools/django-admin-tools";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-constance.nix b/pkgs/by-name/ic/icosa-gallery/django-constance.nix
new file mode 100644
index 000000000000..558fc50efedb
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/django-constance.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitHub,
+  lib,
+
+  buildPythonPackage,
+  django,
+  redis,
+  setuptools,
+  setuptools-scm,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-constance";
+  version = "4.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-constance";
+    tag = finalAttrs.version;
+    hash = "sha256-fs4P4lk6K5eceQ82o7/mW1JLgfuTR0k4799X0VWnG54=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  optional-dependencies = {
+    redis = [
+      redis
+    ];
+  };
+
+  pythonImportsCheck = [
+    "constance"
+  ];
+
+  meta = {
+    description = "Dynamic Django settings";
+    homepage = "https://github.com/jazzband/django-constance";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix b/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
new file mode 100644
index 000000000000..e876573dc34c
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/django-honeypot.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitea,
+  lib,
+
+  buildPythonPackage,
+  django,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-honeypot";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jpt";
+    repo = "django-honeypot";
+    tag = finalAttrs.version;
+    hash = "sha256-8j1/p+GD8ac+y/TT2K6SvJAYogAX3QC12LExt/nJeYk=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  pythonImportsCheck = [
+    "honeypot"
+  ];
+
+  meta = {
+    description = "Django honeypot field utilities";
+    homepage = "https://codeberg.org/jpt/django-honeypot";
+    license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix b/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
new file mode 100644
index 000000000000..27ee80fab296
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/django-simple-math-captcha.nix
@@ -0,0 +1,33 @@
+{
+  fetchPypi,
+  lib,
+
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-simple-math-captcha";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-U2OkdU2tRhsiMkZoAy4IQi3Jpe9hHTWVD9Pakqh9GtM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "simplemathcaptcha"
+  ];
+
+  meta = {
+    description = "Math field/widget captcha for Django forms";
+    homepage = "https://github.com/alsoicode/django-simple-math-captcha";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix b/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix
new file mode 100644
index 000000000000..337b450bf12f
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/ixxy-email-logger.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "ixxy-email-logger";
+  version = "0-unstable-2025-08-28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Ixxy-Open-Source";
+    repo = "ixxy-email-logger";
+    rev = "da4671eebfdd8782b3c274bb095230065bd3ca59";
+    hash = "sha256-OSecCqHpMx+xSSz5cdydFXIDRuzFxfwLG6tnwZF+gAg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "email_logger"
+  ];
+
+  meta = {
+    description = "Email logger";
+    branch = "feature/django4";
+    homepage = "https://github.com/Ixxy-Open-Source/ixxy-email-logger";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/by-name/ic/icosa-gallery/package.nix b/pkgs/by-name/ic/icosa-gallery/package.nix
new file mode 100644
index 000000000000..d52b28599135
--- /dev/null
+++ b/pkgs/by-name/ic/icosa-gallery/package.nix
@@ -0,0 +1,124 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  python3,
+}:
+let
+  python3' = python3.override {
+    packageOverrides = final: prev: {
+      django = final.django_5;
+      django-admin-tools = final.callPackage ./django-admin-tools.nix { };
+      django-constance = final.callPackage ./django-constance.nix { };
+      django-honeypot = final.callPackage ./django-honeypot.nix { };
+      django-simple-math-captcha = final.callPackage ./django-simple-math-captcha.nix { };
+      ixxy-email-logger = final.callPackage ./ixxy-email-logger.nix { };
+    };
+  };
+  python3Packages = python3'.pkgs;
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "icosa-gallery";
+  version = "0-unstable-2026-01-15";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "icosa-foundation";
+    repo = "icosa-gallery";
+    rev = "2fc0fe9505f682b8c11f1b282355790c7eb78e0c";
+    hash = "sha256-w/PF/65eIkg9OgIzWw8VEGKVuepEf8C/xXjeyiLzH+I=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/django";
+
+  patches = [
+    ./BASE_DIR.patch
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      django-admin-tools
+      django-constance
+      django-honeypot
+      django-simple-math-captcha
+      ixxy-email-logger
+
+      b2sdk
+      bcrypt
+      boto3
+      botocore
+      django-autocomplete-light
+      django-axes
+      django-compressor
+      django-cors-headers
+      django-debug-toolbar
+      django-extensions
+      django-ratelimit
+      django-redis
+      django-import-export
+      django-libsass
+      django-maintenance-mode
+      django-ninja
+      django-silk
+      django-storages
+      django
+      gevent
+      gunicorn
+      huey
+      ijson
+      passlib
+      pillow
+      psycopg2
+      pydantic
+      pyjwt
+      python-magic
+      requests
+      s3transfer
+      sentry-sdk
+    ]
+    ++ django-import-export.optional-dependencies.all
+    ++ pydantic.optional-dependencies.email
+    ++ sentry-sdk.optional-dependencies.django;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/icosa-gallery
+    cp -r django_project icosa $out/opt/icosa-gallery
+
+    mkdir -p $out/bin
+    cp -r manage.py $out/bin/icosa-gallery
+
+    ln -s ${lib.getExe python3Packages.gunicorn} $out/opt/icosa-gallery/gunicorn
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PYTHONPATH : "$out/opt/icosa-gallery")
+  '';
+
+  postFixup =
+    let
+      pythonPath = python3Packages.makePythonPath finalAttrs.finalPackage.dependencies;
+    in
+    ''
+      wrapProgram $out/opt/icosa-gallery/gunicorn \
+        --prefix PYTHONPATH : "$out/opt/icosa-gallery:${pythonPath}"
+    '';
+
+  meta = {
+    description = "3D model hosting solution";
+    homepage = "https://github.com/icosa-foundation/icosa-gallery";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "icosa-gallery";
+  };
+})
