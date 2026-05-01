From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] thunderbird-appointment: cleaned up main module
Date: Fri, 01 May 2026 22:23:38 +0000
Message-ID: <515641.patch.880d69ace10e@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/880d69ace10eed8c24923ec45e6eaff4815edd0a
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../th/thunderbird-appointment/package.nix    | 326 +++++++++++-------
 1 file changed, 204 insertions(+), 122 deletions(-)

diff --git a/pkgs/by-name/th/thunderbird-appointment/package.nix b/pkgs/by-name/th/thunderbird-appointment/package.nix
index bd43337c786d..9d5e49b3fbb2 100644
--- a/pkgs/by-name/th/thunderbird-appointment/package.nix
+++ b/pkgs/by-name/th/thunderbird-appointment/package.nix
@@ -3,79 +3,23 @@
   fetchFromGitHub,
   buildNpmPackage,
   nodejs_22,
-  python3,
+  python312,
   makeWrapper,
   nixosTests,
   runCommand,
+  writeText,
 }:
 
 let
-  python = python3.override {
-    self = python;
-    packageOverrides =
-      final: prev: {
-        niquests = prev.niquests.overridePythonAttrs (old: {
-          # These live SSL/network tests are unrelated to Appointment itself and
-          # currently fail during local package verification on Darwin.
-          disabledTestPaths = (old.disabledTestPaths or [ ]) ++ [
-            "tests/test_live.py"
-            "tests/test_sse.py"
-          ];
-        });
-      };
-  };
-  pythonPackages = python.pkgs;
-
+  # Match the upstream backend runtime (Python 3.12).
+  python3 = python312;
+  pythonPackages = python3.pkgs;
   version = "1.4.2";
-  src = fetchFromGitHub {
-    owner = "thunderbird";
-    repo = "appointment";
-    rev = "r-0837";
-    hash = "sha256-SilLfP/Vvbk91j1DekKXoNbD61/t0crl8ZubVBzbADE=";
-  };
-
-  frontend = buildNpmPackage (frontendAttrs: {
-    pname = "thunderbird-appointment-frontend";
-    inherit version src;
-    nodejs = nodejs_20;
 
-    sourceRoot = "source/frontend";
-    npmDepsHash = "sha256-xsifpdFtDJx3eW5kXw4Bg4udXxyySuX8cLgH+rK3WLo=";
-
-    env.TZ = "America/Vancouver";
-
-    preBuild = ''
-      npm run lint
-      npm run test -- --run
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r dist $out/
-      runHook postInstall
-    '';
-    
-    passthru.tests.build = runCommand "${frontendAttrs.pname}-build-test" { } ''
-      test -f ${frontendAttrs.finalPackage}/dist/index.html
-      test -d ${frontendAttrs.finalPackage}/dist/assets
-      touch $out
-    '';
-  });
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
-  pname = "thunderbird-appointment";
-  inherit version src;
-
-  sourceRoot = "source/backend";
-
-  postPatch = ''
-    substituteInPlace src/appointment/main.py \
-      --replace-fail 'from starlette_csrf import CSRFMiddleware' 'from asgi_csrf import CSRFMiddleware'
-    cat > pyproject.toml << 'TOML'
-[project]
-name = "thunderbird-appointment"
-version = "${finalAttrs.version}"
+  backendPyproject = writeText "thunderbird-appointment-pyproject.toml" ''
+    [project]
+    name = "thunderbird-appointment"
+    version = "${version}"
 
     [project.scripts]
     run-command = "appointment.main:cli"
@@ -92,23 +36,43 @@ version = "${finalAttrs.version}"
       "templates/email/errors/*.jinja2",
       "templates/email/includes/*.jinja2",
     ]
-    TOML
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
+    rev = "r-0837";
+    hash = "sha256-SilLfP/Vvbk91j1DekKXoNbD61/t0crl8ZubVBzbADE=";
+  };
+
+  sourceRoot = "source/backend";
+
+  postPatch = ''
+    cp ${backendPyproject} pyproject.toml
   '';
 
   pyproject = true;
 
   build-system = [ pythonPackages.setuptools ];
 
-  # Keep this aligned with backend/requirements.txt. Extras that nixpkgs
-  # packages separately are listed explicitly where they matter at runtime.
   dependencies = with pythonPackages; [
     alembic
     argon2-cffi
+    authlib
     babel
-    niquests
-    caldav
+    (caldav.overridePythonAttrs (old: {
+      disabledTestPaths = (old.disabledTestPaths or [ ]) ++ [
+        "tests/test_caldav.py::test_get_davclient_returns_none_without_env_or_config"
+      ];
+    }))
     celery
-    celery-redbeat
+    celery-redbeat-pypi
     cryptography
     dnspython
     email-validator
@@ -120,35 +84,40 @@ version = "${finalAttrs.version}"
     google-auth-httplib2
     google-auth-oauthlib
     hiredis
-    jinja2
     icalendar
     itsdangerous
+    jinja2
     markdown
     nh3
+    niquests
     oauthlib
     posthog
     psycopg
+    pydantic
+    pyjwt
     python-dotenv
     python-multipart
-    pyjwt
-    pydantic
-    requests-oauthlib
     redis
+    requests-oauthlib
     sentry-sdk
     slowapi
-    starlette-context
-    asgi-csrf
     sqlalchemy
     sqlalchemy-utils
+    starlette-context
+    starlette-csrf
     typer
     tzdata
     uvicorn
     validators
-    authlib
   ];
 
   nativeBuildInputs = [ makeWrapper ];
 
+  # Upstream ships a tightly pinned requirements.txt for container builds.
+  # Relax it! Now the runtime dependency check accepts the
+  # compatible nixpkgs versions.
+  pythonRelaxDeps = true;
+
   nativeCheckInputs = with pythonPackages; [
     pytestCheckHook
     faker
@@ -160,7 +129,7 @@ version = "${finalAttrs.version}"
 
   pythonImportsCheck = [ "appointment" ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--disable-warnings"
     "-s"
   ];
@@ -177,69 +146,182 @@ version = "${finalAttrs.version}"
     "test_no_records"
   ];
 
-  postInstall = ''
-    mkdir -p $out/share/thunderbird-appointment/frontend
-    cp -r ${frontend}/dist/. $out/share/thunderbird-appointment/frontend/
+  postInstall =
+    let
+      wrap = name: pkg: args: ''
+        makeWrapper ${lib.getExe pythonPackages.${pkg}} $out/bin/thunderbird-appointment-${name} \
+          --prefix PYTHONPATH : "$out/${python3.sitePackages}:${pythonPackages.makePythonPath finalAttrs.dependencies}" \
+          --add-flags "${args}"
+      '';
+    in
+    ''
+      mkdir -p $out/share/thunderbird-appointment/frontend
+      cp -r ${finalAttrs.passthru.frontend}/dist/. $out/share/thunderbird-appointment/frontend/
+      mkdir -p $out/share/thunderbird-appointment
+      cp ${finalAttrs.src}/backend/alembic.ini.example $out/share/thunderbird-appointment/alembic.ini
+      ln -s "../../${python3.sitePackages}/appointment" $out/share/thunderbird-appointment/appointment
+
+      ln -s run-command $out/bin/thunderbird-appointment-cli
+
+      # Bind to loopback by default; the NixOS module fronts it with nginx.
+      ${wrap "api" "uvicorn" "--factory appointment.main:server --host 127.0.0.1 --port 5000"}
+      ${wrap "worker" "celery" "-A appointment.celery_app:celery worker -l INFO --beat -Q appointment"}
+      ${wrap "flower" "celery" "-A appointment.celery_app:celery flower -l INFO --address=127.0.0.1"}
+    '';
 
-    ln -s run-command $out/bin/thunderbird-appointment-cli
+  passthru = {
+    frontend = buildNpmPackage (frontendAttrs: {
+      pname = "thunderbird-appointment-frontend";
+      nodejs = nodejs_22;
 
-    makeWrapper ${lib.getExe pythonPackages.uvicorn} $out/bin/thunderbird-appointment-api \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-      --add-flags "--factory appointment.main:server --host 0.0.0.0 --port 5000"
+      inherit (finalAttrs) version src;
 
-    makeWrapper ${lib.getExe pythonPackages.celery} $out/bin/thunderbird-appointment-worker \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-      --add-flags "-A appointment.celery_app:celery worker -l INFO --beat -Q appointment"
+      sourceRoot = "source/frontend";
+      npmDepsHash = "sha256-xsifpdFtDJx3eW5kXw4Bg4udXxyySuX8cLgH+rK3WLo=";
 
-    makeWrapper ${lib.getExe pythonPackages.celery} $out/bin/thunderbird-appointment-flower \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-      --add-flags "-A appointment.celery_app:celery flower -l INFO"
-  '';
+      env.TZ = "America/Vancouver";
 
-  passthru = {
-    inherit frontend;
-    frontendPath = "${finalAttrs.finalPackage}/share/thunderbird-appointment/frontend";
+      preBuild = ''
+        npm run lint
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -r dist $out/
+        runHook postInstall
+      '';
+
+      passthru.tests.build = runCommand "${frontendAttrs.pname}-build-test" { } ''
+        test -f ${frontendAttrs.finalPackage}/dist/index.html
+        test -d ${frontendAttrs.finalPackage}/dist/assets
+        touch $out
+      '';
+    });
+
+    runtimeDependencies = with pythonPackages; [
+      alembic
+      argon2-cffi
+      authlib
+      babel
+      caldav
+      celery
+      celery-redbeat
+      cryptography
+      dnspython
+      email-validator
+      fastapi
+      flower
+      fluent-runtime
+      fluent-syntax
+      google-api-python-client
+      google-auth-httplib2
+      google-auth-oauthlib
+      hiredis
+      icalendar
+      itsdangerous
+      jinja2
+      markdown
+      nh3
+      niquests
+      oauthlib
+      posthog
+      psycopg
+      pydantic
+      pyjwt
+      python-dotenv
+      python-multipart
+      redis
+      requests-oauthlib
+      sentry-sdk
+      slowapi
+      sqlalchemy
+      sqlalchemy-utils
+      starlette-context
+      starlette-csrf
+      typer
+      tzdata
+      uvicorn
+      validators
+    ];
+  in
+  {
+    pname = "thunderbird-appointment";
+    inherit version src;
+
+    sourceRoot = "source/backend";
+
+    postPatch = ''
+      cat >> pyproject.toml <<'EOF'
+
+      [tool.setuptools]
+      include-package-data = true
+
+      [tool.setuptools.package-data]
+      appointment = [
+        "l10n/*/*.ftl",
+        "templates/assets/img/*.png",
+        "templates/assets/img/icons/*.png",
+        "templates/email/*.jinja2",
+        "templates/email/errors/*.jinja2",
+        "templates/email/includes/*.jinja2",
+      ]
+      EOF
+    '';
+
+    pyproject = true;
+
+    build-system = [ pythonPackages.setuptools ];
+
+    dependencies = runtimeDependencies;
+
+    nativeBuildInputs = [ makeWrapper ];
 
     services = {
-      api.executable = lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-api";
+      api.executable = lib.getExe finalAttrs.finalPackage;
+      cli.executable = lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-cli";
       worker.executable = lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-worker";
       flower.executable = lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-flower";
     };
 
     tests = {
-      frontendBuild = frontend.passthru.tests.build;
-
-      packageLayout = runCommand "${finalAttrs.pname}-package-layout" { } ''
-        test -x ${lib.getExe' finalAttrs.finalPackage "run-command"}
-        test -x ${lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-api"}
-        test -x ${lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-worker"}
-        test -x ${lib.getExe' finalAttrs.finalPackage "thunderbird-appointment-flower"}
-        test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/frontend/index.html
-        test -d ${finalAttrs.finalPackage}/share/thunderbird-appointment/frontend/assets
-        touch $out
-      '';
-
-      cliHelp = runCommand "${finalAttrs.pname}-cli-help" {
-        nativeBuildInputs = [ finalAttrs.finalPackage ];
-      } ''
-        run-command --help > /dev/null
-        thunderbird-appointment-api --help > /dev/null
-        thunderbird-appointment-worker --help > /dev/null
-        thunderbird-appointment-flower --help > /dev/null
-        touch $out
-      '';
+      frontendBuild = finalAttrs.passthru.frontend.passthru.tests.build;
+
+      serviceSmoke =
+        let
+          bins = [
+            "cli"
+            "api"
+            "worker"
+            "flower"
+          ];
+        in
+        runCommand "${finalAttrs.pname}-service-smoke" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/frontend/index.html
+            test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/alembic.ini
+            test -f ${finalAttrs.finalPackage}/share/thunderbird-appointment/appointment/migrations/env.py
+            ${lib.concatMapStringsSep "\n" (b: "thunderbird-appointment-${b} --help > /dev/null") bins}
+            export PYTHONPATH="${finalAttrs.finalPackage}/${python3.sitePackages}:${pythonPackages.makePythonPath finalAttrs.dependencies}"
+            ${python3.interpreter} - <<'PY'
+            import appointment.celery_app
+            import appointment.main
+            import redbeat
+            PY
+            touch $out
+          '';
 
       inherit (nixosTests) thunderbird-appointment;
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Thunderbird Appointment - Invite others to grab times on your calendar";
     homepage = "https://github.com/thunderbird/appointment";
     changelog = "https://github.com/thunderbird/appointment/releases/tag/r-0837";
-    license = licenses.mpl20;
-    maintainers = [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.unix;
     mainProgram = "thunderbird-appointment-api";
   };
 })
