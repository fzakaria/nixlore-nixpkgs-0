From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.advanced-alchemy: init at 1.11.0
Date: Tue, 01 Sep 2026 16:48:04 +0000
Message-ID: <558849.patch.a9b51bcc96bf@nixpkgs.nixlore.dev>
In-Reply-To: <558849@nixpkgs.nixlore.dev>
References: <558849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558849/commits/a9b51bcc96bf0471093f0fcec63d0d7037fe48cb
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-alchemy/default.nix              | 162 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/development/python-modules/advanced-alchemy/default.nix

diff --git a/pkgs/development/python-modules/advanced-alchemy/default.nix b/pkgs/development/python-modules/advanced-alchemy/default.nix
new file mode 100644
index 000000000000..9ab97c3ce5f5
--- /dev/null
+++ b/pkgs/development/python-modules/advanced-alchemy/default.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatchling,
+  alembic,
+  eval-type-backport,
+  exceptiongroup,
+  greenlet,
+  rich-click,
+  sqlalchemy,
+  typing-extensions,
+  argon2-cffi,
+  cryptography,
+  dogpile-cache,
+  fastnanoid,
+  fsspec,
+  obstore,
+  passlib,
+  pwdlib,
+  pyotp,
+  uuid-utils,
+  aiosqlite,
+  asgi-lifespan,
+  attrs,
+  cattrs,
+  dishka,
+  fastapi,
+  flask,
+  flask-sqlalchemy,
+  litestar,
+  msgspec,
+  numpy,
+  pgvector,
+  pydantic,
+  pydantic-extra-types,
+  pytest-asyncio,
+  pytest-lazy-fixtures,
+  pytest-mock,
+  pytest-xdist,
+  pytestCheckHook,
+  sanic,
+  sanic-ext,
+  sanic-testing,
+  sqlmodel,
+  starlette,
+  sybil,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "advanced-alchemy";
+  version = "1.11.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "litestar-org";
+    repo = "advanced-alchemy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mAwtgqtmCewTWK8XbGMzMqaC1s8tnTi7fSc2BTTGfdU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    alembic
+    greenlet
+    sqlalchemy
+    typing-extensions
+    rich-click
+  ]
+  ++ lib.optionals (pythonOlder "3.10") [ eval-type-backport ]
+  ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ];
+
+  optional-dependencies = {
+    argon2 = [ argon2-cffi ];
+    cryptography = [ cryptography ];
+    dogpile = [ dogpile-cache ];
+    fsspec = [ fsspec ];
+    nanoid = [ fastnanoid ];
+    obstore = [ obstore ];
+    passlib = [ passlib ] ++ passlib.optional-dependencies.argon2;
+    pwdlib = [
+      pwdlib
+      argon2-cffi
+    ];
+    pyotp = [ pyotp ];
+    uuid = [ uuid-utils ];
+  };
+
+  nativeCheckInputs = [
+    aiosqlite
+    argon2-cffi
+    asgi-lifespan
+    attrs
+    cattrs
+    cryptography
+    dishka
+    dogpile-cache
+    fastapi
+    flask
+    flask-sqlalchemy
+    fsspec
+    litestar
+    msgspec
+    numpy
+    passlib
+    pgvector
+    pwdlib
+    pydantic
+    pydantic-extra-types
+    pyotp
+    pytest-asyncio
+    pytest-lazy-fixtures
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+    sanic
+    sanic-ext
+    sanic-testing
+    sqlmodel
+    starlette
+    sybil
+    typer
+    uuid-utils
+  ];
+
+  postPatch = ''
+    # fsspec expects memory without a URI scheme
+    substituteInPlace tests/fixtures/uuid/models.py tests/fixtures/bigint/models.py \
+      --replace-fail 'register_backend("memory://", "memory")' 'register_backend("memory", "memory")'
+  '';
+
+  pythonImportsCheck = [ "advanced_alchemy" ];
+
+  enabledTestPaths = [ "tests/unit" ];
+
+  # Stop pytest from loading tests/conftest.py which needs Docker databases we do not have
+  pytestFlags = [ "--confcutdir=tests/unit" ];
+
+  disabledTests = [
+    # Has a 1-2 second time limit that is often exceeded
+    "test_model_from_dict_performance"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Ready-to-go SQLAlchemy concoctions";
+    homepage = "https://advanced-alchemy.litestar.dev/latest/";
+    changelog = "https://github.com/litestar-org/advanced-alchemy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "alchemy";
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f1e98da4130..2f4d2120d37e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -118,6 +118,8 @@ self: super: with self; {
 
   adsbcot = callPackage ../development/python-modules/adsbcot { };
 
+  advanced-alchemy = callPackage ../development/python-modules/advanced-alchemy { };
+
   advantage-air = callPackage ../development/python-modules/advantage-air { };
 
   aeidon = callPackage ../development/python-modules/aeidon { };
