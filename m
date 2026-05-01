From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] thunderbird-appointment: init at 1.4.1
Date: Fri, 01 May 2026 22:23:33 +0000
Message-ID: <515641.patch.5a74c53230b1@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/5a74c53230b1e8aabd48c2107d003b88e742bb0c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../th/thunderbird-appointment/package.nix    | 134 ++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/th/thunderbird-appointment/package.nix

diff --git a/pkgs/by-name/th/thunderbird-appointment/package.nix b/pkgs/by-name/th/thunderbird-appointment/package.nix
new file mode 100644
index 000000000000..f453a3398887
--- /dev/null
+++ b/pkgs/by-name/th/thunderbird-appointment/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  python3,
+  makeWrapper,
+  nixosTests,
+}:
+
+let
+  version = "1.4.1";
+  src = fetchFromGitHub {
+    owner = "thunderbird";
+    repo = "appointment";
+    rev = "r-0825";
+    hash = "sha256-hgZuokYobQP57dBbIvtaH2ynaMl8h3pc9vIoDgGs0uI=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "thunderbird-appointment-frontend";
+    inherit version src;
+    sourceRoot = "source/frontend";
+    npmDepsHash = "sha256-TmhsLwMbGpBW7QXfIHc3cemD/L8fWh97yOZSLvj2YY4=";
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist $out/
+      runHook postInstall
+    '';
+  };
+in
+python3.pkgs.buildPythonApplication {
+
+  pname = "thunderbird-appointment";
+  inherit version src;
+
+  sourceRoot = "source/backend";
+
+  postPatch = ''
+    substituteInPlace src/appointment/main.py \
+      --replace-fail 'from starlette_csrf import CSRFMiddleware' 'from asgi_csrf import CSRFMiddleware'
+  '';
+
+  pyproject = true;
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    alembic
+    argon2-cffi
+    babel
+    niquests
+    caldav
+    celery
+
+    celery-redbeat
+    cryptography
+    dnspython
+    fastapi
+    flower
+    fluent-runtime
+    fluent-syntax
+    google-api-python-client
+    google-auth-httplib2
+    google-auth-oauthlib
+    hiredis
+    jinja2
+    icalendar
+    itsdangerous
+    markdown
+    nh3
+    oauthlib
+    posthog
+    psycopg
+    python-dotenv
+    python-multipart
+    pyjwt
+    pydantic
+    requests-oauthlib
+    redis
+    sentry-sdk
+    slowapi
+    starlette-context
+    asgi-csrf
+    sqlalchemy
+    sqlalchemy-utils
+    typer
+    tzdata
+    uvicorn
+    validators
+    authlib
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    faker
+    httpx
+    freezegun
+    coverage
+    ruff
+  ];
+
+  pythonImportsCheck = [ "appointment" ];
+
+  env = {
+    APP_SECRET_KEY = "test-key-for-tests";
+    DB_URL = "sqlite:///:memory:";
+    APP_ALLOW_FIRST_TIME_REGISTER = "true";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/thunderbird-appointment/frontend
+    cp -r ${frontend}/* $out/share/thunderbird-appointment/frontend/
+
+    makeWrapper ${python3.interpreter} $out/bin/run-command \
+      --prefix PYTHONPATH : "$out/${python3.sitePackages}" \
+      --add-flags "-m appointment.main"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) thunderbird-appointment;
+  };
+
+  meta = with lib; {
+    description = "Thunderbird Appointment - Invite others to grab times on your calendar";
+    homepage = "https://github.com/thunderbird/appointment";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+    mainProgram = "run-command";
+  };
+}
