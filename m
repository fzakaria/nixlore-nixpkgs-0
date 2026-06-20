From: =?utf-8?q?Pedro_Magalh=C3=A3es?= <pedrojrmagalhaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] securo: init at 0.23.0
Date: Sat, 20 Jun 2026 15:42:26 +0000
Message-ID: <533641.patch.1d248674315e@nixpkgs.nixlore.dev>
In-Reply-To: <533641@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641/commits/1d248674315ef798fcfa456a71b8c4ce751c5825
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/securo/package.nix | 214 +++++++++++++++++++++++++++++
 1 file changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/se/securo/package.nix

diff --git a/pkgs/by-name/se/securo/package.nix b/pkgs/by-name/se/securo/package.nix
new file mode 100644
index 000000000000..f0d1cd736c84
--- /dev/null
+++ b/pkgs/by-name/se/securo/package.nix
@@ -0,0 +1,214 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+  buildNpmPackage,
+  importNpmLock,
+  nixosTests,
+  nix-update-script,
+}:
+
+let
+  frontend =
+    finalAttrs:
+    buildNpmPackage {
+      pname = "securo-frontend";
+      inherit (finalAttrs) src version;
+      npmDeps = importNpmLock { npmRoot = "${finalAttrs.src}/frontend"; };
+      npmConfigHook = importNpmLock.hooks.npmConfigHook;
+
+      sourceRoot = "source/frontend";
+
+      env.VITE_APP_VERSION = finalAttrs.version;
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/share/securo-ui
+        cp -r dist/* $out/share/securo-ui/
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "Web frontend for the Securo personal finance manager";
+        homepage = "https://github.com/securo-finance/securo";
+        license = lib.licenses.agpl3Only;
+        maintainers = with lib.maintainers; [ pjrm ];
+      };
+    };
+
+  # TODO: drop these overrides once fastapi-users and
+  # fastapi-users-db-sqlalchemy land in nixpkgs.
+  # https://github.com/NixOS/nixpkgs/pull/487106
+  py = python3.override {
+    packageOverrides = self: super: {
+      fastapi-users = self.buildPythonPackage rec {
+        pname = "fastapi-users";
+        version = "15.0.5";
+        pyproject = true;
+
+        src = fetchPypi {
+          pname = "fastapi_users";
+          inherit version;
+          hash = "sha256-CX9pcBiU5lDDRt+Jsc2woJzxOSNPTLmo7OJ1r06Y4gI=";
+        };
+
+        build-system = with self; [
+          hatchling
+          hatch-regex-commit
+        ];
+
+        dependencies = with self; [
+          email-validator
+          fastapi
+          makefun
+          pwdlib
+          pyjwt
+          python-multipart
+        ];
+
+        pythonRelaxDeps = [ "pwdlib" ];
+
+        pythonImportsCheck = [ "fastapi_users" ];
+      };
+
+      fastapi-users-db-sqlalchemy = self.buildPythonPackage rec {
+        pname = "fastapi-users-db-sqlalchemy";
+        version = "7.0.0";
+        pyproject = true;
+
+        src = fetchPypi {
+          pname = "fastapi_users_db_sqlalchemy";
+          inherit version;
+          hash = "sha256-aCPu7fipL4GSdqKyIQ7x3P1x/otuN/e02o0cYOPf1ZU=";
+        };
+
+        build-system = with self; [
+          hatchling
+          hatch-regex-commit
+        ];
+
+        dependencies = with self; [
+          fastapi-users
+          sqlalchemy
+        ];
+
+        pythonImportsCheck = [ "fastapi_users_db_sqlalchemy" ];
+      };
+    };
+  };
+in
+py.pkgs.buildPythonPackage (finalAttrs: {
+  pname = "securo-backend";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "securo-finance";
+    repo = "securo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wvwzj2HyRtJKScw7i3yPPNxvTURAVTM9ew39xQrloe0=";
+  };
+
+  sourceRoot = "source/backend";
+  pyproject = true;
+
+  build-system = with py.pkgs; [
+    setuptools
+  ];
+
+  dependencies =
+    with py.pkgs;
+    [
+      aiobotocore
+      aiofiles
+      alembic
+      asyncpg
+      celery
+      cryptography
+      fastapi
+      fastapi-users
+      fastapi-users-db-sqlalchemy
+      fastembed
+      httpx
+      ofxparse
+      passlib
+      pgvector
+      pydantic
+      pydantic-settings
+      pyotp
+      pypdf
+      pypdfium2
+      python-jose
+      python-multipart
+      pyzipper
+      redis
+      reportlab
+      sqlalchemy
+      tzlocal
+      uvicorn
+      webauthn
+      yfinance
+    ]
+    ++ celery.optional-dependencies.redis
+    ++ passlib.optional-dependencies.bcrypt
+    ++ python-jose.optional-dependencies.cryptography
+    ++ redis.optional-dependencies.hiredis
+    ++ uvicorn.optional-dependencies.standard;
+
+  pythonRelaxDeps = [
+    "cryptography"
+    "pypdfium2"
+  ];
+
+  preInstallCheck = ''
+    export SECRET_KEY=nix-build-import-check
+  '';
+
+  postInstall = ''
+    cp -r mcp_server $out/${py.sitePackages}/mcp_server
+
+    mkdir -p $out/share/securo
+    cp alembic.ini $out/share/securo/
+    cp -r alembic $out/share/securo/
+  '';
+
+  nativeCheckInputs = with py.pkgs; [
+    aiosqlite
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    "tests/test_code_plugins.py"
+    "tests/test_example_provider_plugin.py"
+    "tests/test_plugin_icons.py"
+    "tests/test_plugin_logos.py"
+    "tests/test_plugin_routines.py"
+    "tests/test_plugin_runner.py"
+    "tests/test_provider_plugins.py"
+    "tests/test_report_plugins.py"
+    "tests/test_widget_plugins.py"
+  ];
+
+  pythonImportsCheck = [
+    "app.main"
+    "mcp_server.main"
+  ];
+
+  passthru = {
+    frontend = frontend finalAttrs;
+    tests = {
+      inherit (nixosTests) securo;
+    };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
+  };
+
+  meta = {
+    description = "Self-hosted personal finance manager";
+    homepage = "https://github.com/securo-finance/securo";
+    changelog = "https://github.com/securo-finance/securo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ pjrm ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
