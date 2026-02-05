From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-users{,-db-sqlalchemy}: init at 15.0.3, 7.0.0
Date: Thu, 05 Feb 2026 02:24:36 +0000
Message-ID: <487106.patch.c6fed18974e4@nixpkgs.nixlore.dev>
In-Reply-To: <487106@nixpkgs.nixlore.dev>
References: <487106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487106/commits/c6fed18974e4c030b62d210e6b4e5371dae7cdf2
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fastapi-users-db-sqlalchemy/default.nix   | 57 +++++++++++
 .../python-modules/fastapi-users/default.nix  | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 3 files changed, 160 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-users-db-sqlalchemy/default.nix
 create mode 100644 pkgs/development/python-modules/fastapi-users/default.nix

diff --git a/pkgs/development/python-modules/fastapi-users-db-sqlalchemy/default.nix b/pkgs/development/python-modules/fastapi-users-db-sqlalchemy/default.nix
new file mode 100644
index 000000000000..dbe38ecb922c
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-users-db-sqlalchemy/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-regex-commit,
+
+  # dependencies
+  fastapi-users,
+  sqlalchemy,
+
+  # tests
+  aiosqlite,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-users-db-sqlalchemy";
+  version = "7.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fastapi-users";
+    repo = "fastapi-users-db-sqlalchemy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VP//iYzyflqzCn/SkgeoSN+DjirLBWuH9yDJwtcCXCA=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-regex-commit
+  ];
+
+  dependencies = [
+    fastapi-users
+    sqlalchemy
+  ];
+
+  nativeCheckInputs = [
+    aiosqlite
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fastapi_users_db_sqlalchemy" ];
+
+  meta = {
+    changelog = "https://github.com/fastapi-users/fastapi-users-db-sqlalchemy/releases/tag/${finalAttrs.src.tag}";
+    description = "FastAPI Users database adapter for SQLAlchemy";
+    homepage = "https://github.com/fastapi-users/fastapi-users-db-sqlalchemy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mulatta ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastapi-users/default.nix b/pkgs/development/python-modules/fastapi-users/default.nix
new file mode 100644
index 000000000000..d5a2e42d162c
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-users/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-regex-commit,
+
+  # dependencies
+  email-validator,
+  fastapi,
+  makefun,
+  pyjwt,
+  pwdlib,
+  python-multipart,
+
+  # optional-dependencies
+  fastapi-users-db-sqlalchemy,
+  httpx-oauth,
+  redis,
+
+  # tests
+  asgi-lifespan,
+  cryptography,
+  httpx,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-users";
+  version = "15.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fastapi-users";
+    repo = "fastapi-users";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0Lx7heqwLt7S8CIY5eG6R/76NuhUtbU6yicEnLhuu0Q=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-regex-commit
+  ];
+
+  pythonRelaxDeps = [ "python-multipart" ];
+
+  dependencies = [
+    email-validator
+    fastapi
+    makefun
+    pyjwt
+    pwdlib
+    python-multipart
+  ];
+
+  optional-dependencies = {
+    oauth = [ httpx-oauth ];
+    redis = [ redis ];
+    sqlalchemy = [ fastapi-users-db-sqlalchemy ];
+  };
+
+  nativeCheckInputs = [
+    asgi-lifespan
+    cryptography
+    httpx
+    httpx-oauth
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Require database backends (sqlalchemy, beanie)
+    "tests/test_router_users.py"
+    "tests/test_router_auth.py"
+    "tests/test_router_register.py"
+    "tests/test_router_reset.py"
+    "tests/test_router_verify.py"
+    "tests/test_router_oauth.py"
+    # Requires redis
+    "tests/test_authentication_strategy_redis.py"
+  ];
+
+  pythonImportsCheck = [ "fastapi_users" ];
+
+  meta = {
+    changelog = "https://github.com/fastapi-users/fastapi-users/releases/tag/${finalAttrs.src.tag}";
+    description = "Ready-to-use and customizable users management for FastAPI";
+    homepage = "https://github.com/fastapi-users/fastapi-users";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mulatta ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c315dd310feb..5bde99ee7cde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5286,6 +5286,12 @@ self: super: with self; {
 
   fastapi-sso = callPackage ../development/python-modules/fastapi-sso { };
 
+  fastapi-users = callPackage ../development/python-modules/fastapi-users { };
+
+  fastapi-users-db-sqlalchemy =
+    callPackage ../development/python-modules/fastapi-users-db-sqlalchemy
+      { };
+
   fastapi-versionizer = callPackage ../development/python-modules/fastapi-versionizer { };
 
   fastavro = callPackage ../development/python-modules/fastavro { };
