From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] celery-redbeat-pypi: init at 2.3.3
Date: Fri, 01 May 2026 22:23:40 +0000
Message-ID: <515641.patch.4495a6970c52@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/4495a6970c527e98e86380c09def0e5d0e8741ea
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nixpkgs' selected Python runtime and eagerly resolve Appointment's Schedule-to-CalendarBase forward reference after CalendarBase is defined. This avoids lazy Pydantic schema rebuilding inside Freezegun's patched datetime context on Python 3.14.

Assisted-by: Codex (gpt-6-luna)
---
 .../th/thunderbird-appointment/package.nix    | 240 ++++++++----------
 .../celery-redbeat-pypi/default.nix           |  54 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 157 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/development/python-modules/celery-redbeat-pypi/default.nix

diff --git a/pkgs/by-name/th/thunderbird-appointment/package.nix b/pkgs/by-name/th/thunderbird-appointment/package.nix
index 9d5e49b3fbb2..59589ef6af70 100644
--- a/pkgs/by-name/th/thunderbird-appointment/package.nix
+++ b/pkgs/by-name/th/thunderbird-appointment/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  buildNpmPackage,
-  nodejs_22,
-  python312,
+  stdenv,
+  fetchPnpmDeps,
+  pnpm_11,
+  pnpmConfigHook,
+  nodejs_24,
+  python3,
   makeWrapper,
   nixosTests,
   runCommand,
@@ -11,57 +14,9 @@
 }:
 
 let
-  # Match the upstream backend runtime (Python 3.12).
-  python3 = python312;
   pythonPackages = python3.pkgs;
-  version = "1.4.2";
-
-  backendPyproject = writeText "thunderbird-appointment-pyproject.toml" ''
-    [project]
-    name = "thunderbird-appointment"
-    version = "${version}"
-
-    [project.scripts]
-    run-command = "appointment.main:cli"
-
-    [tool.setuptools]
-    include-package-data = true
-
-    [tool.setuptools.package-data]
-    appointment = [
-      "l10n/*/*.ftl",
-      "templates/assets/img/*.png",
-      "templates/assets/img/icons/*.png",
-      "templates/email/*.jinja2",
-      "templates/email/errors/*.jinja2",
-      "templates/email/includes/*.jinja2",
-    ]
-  '';
-
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
-  pname = "thunderbird-appointment";
-  inherit version;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "thunderbird";
-    repo = "appointment";
-    rev = "r-0837";
-    hash = "sha256-SilLfP/Vvbk91j1DekKXoNbD61/t0crl8ZubVBzbADE=";
-  };
-
-  sourceRoot = "source/backend";
-
-  postPatch = ''
-    cp ${backendPyproject} pyproject.toml
-  '';
-
-  pyproject = true;
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies = with pythonPackages; [
+  version = "1.9.1";
+  runtimeDependencies = with pythonPackages; [
     alembic
     argon2-cffi
     authlib
@@ -111,6 +66,73 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     validators
   ];
 
+  backendPyproject = writeText "thunderbird-appointment-pyproject.toml" ''
+    [project]
+    name = "thunderbird-appointment"
+    version = "${version}"
+
+    [project.scripts]
+    run-command = "appointment.main:cli"
+
+    [tool.setuptools]
+    include-package-data = true
+
+    [tool.setuptools.package-data]
+    appointment = [
+      "l10n/*/*.ftl",
+      "templates/assets/img/*.png",
+      "templates/assets/img/icons/*.png",
+      "templates/email/*.jinja2",
+      "templates/email/errors/*.jinja2",
+      "templates/email/includes/*.jinja2",
+    ]
+  '';
+
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
+  pname = "thunderbird-appointment";
+  inherit version;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "thunderbird";
+    repo = "appointment";
+    rev = "r-0942";
+    hash = "sha256-o6dUQLHtNmliSOBp/gf46uez4aZT/jrCWmfobpK//b8=";
+  };
+
+  sourceRoot = "source/backend";
+
+  postPatch = ''
+    cp ${backendPyproject} pyproject.toml
+
+    # Resolve Schedule's CalendarBase forward reference before tests freeze
+    # time. Freezegun patches the module-level `date` name, which breaks
+    # Pydantic's lazy rebuild of this model on the first request in that scope.
+    python3 - <<'PY'
+    from pathlib import Path
+
+    path = Path("src/appointment/database/schemas.py")
+    source = path.read_text()
+    marker = "class CalendarBase(BaseModel):\n"
+    end = "\n\nclass CalendarConnectionOut("
+    if source.count(marker) != 1 or source.count(end) != 1:
+        raise SystemExit("unexpected Appointment schema layout")
+    start = source.index(marker)
+    insertion = source.index(end, start)
+    if "Schedule.model_rebuild()" in source:
+        raise SystemExit("Schedule schema rebuild already present")
+    source = source[:insertion] + "\n\n# Resolve Schedule's CalendarBase forward reference eagerly.\nSchedule.model_rebuild()" + source[insertion:]
+    path.write_text(source)
+    PY
+  '';
+
+  pyproject = true;
+
+  build-system = [ pythonPackages.setuptools ];
+
+  dependencies = runtimeDependencies;
+
   nativeBuildInputs = [ makeWrapper ];
 
   # Upstream ships a tightly pinned requirements.txt for container builds.
@@ -150,7 +172,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     let
       wrap = name: pkg: args: ''
         makeWrapper ${lib.getExe pythonPackages.${pkg}} $out/bin/thunderbird-appointment-${name} \
-          --prefix PYTHONPATH : "$out/${python3.sitePackages}:${pythonPackages.makePythonPath finalAttrs.dependencies}" \
+          --prefix PYTHONPATH : "$out/${python3.sitePackages}:${pythonPackages.makePythonPath runtimeDependencies}" \
           --add-flags "${args}"
       '';
     in
@@ -170,19 +192,35 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     '';
 
   passthru = {
-    frontend = buildNpmPackage (frontendAttrs: {
+    frontend = stdenv.mkDerivation (frontendAttrs: {
       pname = "thunderbird-appointment-frontend";
-      nodejs = nodejs_22;
-
       inherit (finalAttrs) version src;
 
       sourceRoot = "source/frontend";
-      npmDepsHash = "sha256-xsifpdFtDJx3eW5kXw4Bg4udXxyySuX8cLgH+rK3WLo=";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (frontendAttrs) pname version src;
+        sourceRoot = "${frontendAttrs.src.name}/frontend";
+        pnpm = pnpm_11;
+        fetcherVersion = 4;
+        hash = "sha256-Jw/dxpnnnpKeP13UcEHORtSVbJ5Ez2pbFtZLcrV/b74=";
+      };
+
+      nativeBuildInputs = [
+        nodejs_24
+        pnpm_11
+        pnpmConfigHook
+      ];
+
+      buildInputs = [ frontendAttrs.pnpmDeps ];
 
       env.TZ = "America/Vancouver";
 
-      preBuild = ''
-        npm run lint
+      buildPhase = ''
+        runHook preBuild
+        pnpm run lint
+        pnpm run build
+        runHook postBuild
       '';
 
       installPhase = ''
@@ -199,83 +237,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       '';
     });
 
-    runtimeDependencies = with pythonPackages; [
-      alembic
-      argon2-cffi
-      authlib
-      babel
-      caldav
-      celery
-      celery-redbeat
-      cryptography
-      dnspython
-      email-validator
-      fastapi
-      flower
-      fluent-runtime
-      fluent-syntax
-      google-api-python-client
-      google-auth-httplib2
-      google-auth-oauthlib
-      hiredis
-      icalendar
-      itsdangerous
-      jinja2
-      markdown
-      nh3
-      niquests
-      oauthlib
-      posthog
-      psycopg
-      pydantic
-      pyjwt
-      python-dotenv
-      python-multipart
-      redis
-      requests-oauthlib
-      sentry-sdk
-      slowapi
-      sqlalchemy
-      sqlalchemy-utils
-      starlette-context
-      starlette-csrf
-      typer
-      tzdata
-      uvicorn
-      validators
-    ];
-  in
-  {
-    pname = "thunderbird-appointment";
-    inherit version src;
-
-    sourceRoot = "source/backend";
-
-    postPatch = ''
-      cat >> pyproject.toml <<'EOF'
-
-      [tool.setuptools]
-      include-package-data = true
-
-      [tool.setuptools.package-data]
-      appointment = [
-        "l10n/*/*.ftl",
-        "templates/assets/img/*.png",
-        "templates/assets/img/icons/*.png",
-        "templates/email/*.jinja2",
-        "templates/email/errors/*.jinja2",
-        "templates/email/includes/*.jinja2",
-      ]
-      EOF
-    '';
-
-    pyproject = true;
-
-    build-system = [ pythonPackages.setuptools ];
-
-    dependencies = runtimeDependencies;
-
-    nativeBuildInputs = [ makeWrapper ];
+    frontendPath = "${finalAttrs.finalPackage}/share/thunderbird-appointment/frontend";
 
     services = {
       api.executable = lib.getExe finalAttrs.finalPackage;
@@ -302,7 +264,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
             test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/alembic.ini
             test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/appointment/migrations/env.py
             ${lib.concatMapStringsSep "\n" (b: "thunderbird-appointment-${b} --help > /dev/null") bins}
-            export PYTHONPATH="${finalAttrs.finalPackage}/${python3.sitePackages}:${pythonPackages.makePythonPath finalAttrs.dependencies}"
+            export PYTHONPATH="${finalAttrs.finalPackage}/${python3.sitePackages}:${pythonPackages.makePythonPath runtimeDependencies}"
             ${python3.interpreter} - <<'PY'
             import appointment.celery_app
             import appointment.main
@@ -318,7 +280,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Thunderbird Appointment - Invite others to grab times on your calendar";
     homepage = "https://github.com/thunderbird/appointment";
-    changelog = "https://github.com/thunderbird/appointment/releases/tag/r-0837";
+    changelog = "https://github.com/thunderbird/appointment/releases/tag/r-0942";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ philocalyst ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/celery-redbeat-pypi/default.nix b/pkgs/development/python-modules/celery-redbeat-pypi/default.nix
new file mode 100644
index 000000000000..f408f975cf90
--- /dev/null
+++ b/pkgs/development/python-modules/celery-redbeat-pypi/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  celery,
+  fakeredis,
+  fetchPypi,
+  pbr,
+  pytestCheckHook,
+  python-dateutil,
+  pytz,
+  redis,
+  setuptools,
+  tenacity,
+}:
+
+buildPythonPackage rec {
+  pname = "celery-redbeat";
+  version = "2.3.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "celery_redbeat";
+    inherit version;
+    hash = "sha256-9SZktJCykjp4fZ80jykSQ2AUML+Ow4O255hwoXMe6So=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [ setuptools ];
+  nativeBuildInputs = [ pbr ];
+
+  dependencies = [
+    celery
+    python-dateutil
+    redis
+    tenacity
+  ];
+
+  nativeCheckInputs = [
+    fakeredis
+    pytestCheckHook
+    pytz
+  ];
+
+  pythonImportsCheck = [ "redbeat" ];
+
+  meta = {
+    description = "Celery Beat scheduler backed by Redis";
+    homepage = "https://github.com/sibson/redbeat";
+    changelog = "https://github.com/sibson/redbeat/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92400dc9eec3..c9313571992c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2988,6 +2988,8 @@ self: super: with self; {
 
   celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
 
+  celery-redbeat-pypi = callPackage ../development/python-modules/celery-redbeat-pypi { };
+
   celery-singleton = callPackage ../development/python-modules/celery-singleton { };
 
   celery-types = callPackage ../development/python-modules/celery-types { };
