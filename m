From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] gramps-webapi: init at 3.25.1
Date: Thu, 24 Sep 2026 10:48:29 +0000
Message-ID: <566475.patch.8c5db3b09d29@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/8c5db3b09d2960b072913b8dfbbbd3481581ab98
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gramps-project/gramps-web-api
---
 pkgs/by-name/gr/gramps-webapi/package.nix | 134 ++++++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/gr/gramps-webapi/package.nix

diff --git a/pkgs/by-name/gr/gramps-webapi/package.nix b/pkgs/by-name/gr/gramps-webapi/package.nix
new file mode 100644
index 000000000000..bf670ec7f630
--- /dev/null
+++ b/pkgs/by-name/gr/gramps-webapi/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gobject-introspection,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gramps-webapi";
+  version = "3.25.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps-web-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zeb3n3VIZ7tlr/e5yYzmKgfkYhoj/JqMGEqZ2Ry3d6o=";
+  };
+
+  pythonRelaxDeps = [
+    "pillow"
+    "pygobject"
+    "pywebpush"
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      alembic
+      authlib
+      bleach
+      boto3
+      celery
+      click
+      cryptography
+      ffmpeg-python
+      flask
+      flask-caching
+      flask-compress
+      flask-cors
+      flask-jwt-extended
+      flask-limiter
+      flask-smorest
+      flask-sqlalchemy
+      gramps
+      gramps-gedcom7
+      gramps-object-query-language
+      gramps-ql
+      httpx
+      jsonschema
+      limits
+      marshmallow
+      object-ql
+      orjson
+      pdf2image
+      pillow
+      psycopg2-binary
+      py-vapid
+      pygobject3
+      pytesseract
+      pywebpush
+      requests
+      sqlalchemy
+      typing-extensions
+      unidecode
+      waitress
+      webargs
+      yclade
+    ]
+    ++ bleach.optional-dependencies.css
+    ++ celery.optional-dependencies.redis;
+
+  optional-dependencies = {
+    ai =
+      with python3Packages;
+      [
+        pydantic-ai-slim
+        sentence-transformers
+        accelerate
+      ]
+      ++ pydantic-ai-slim.optional-dependencies.openai;
+    face = with python3Packages; [
+      opencv-python-headless
+    ];
+    sentry = with python3Packages; [ sentry-sdk ] ++ sentry-sdk.optional-dependencies.flask;
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+      moto
+      writableTmpDirAsHomeHook
+    ]
+    ++ moto.optional-dependencies.s3;
+
+  disabledTestPaths = [
+    # Slow and require every LLM provider SDK,
+    # PyTorch and Internet access to download an embedding model
+    "tests/test_llm_agent.py"
+    "tests/test_llm_errors.py"
+    "tests/test_llm_history.py"
+    "tests/test_llm_render.py"
+    "tests/test_llm_tools.py"
+    "tests/test_endpoints"
+  ];
+
+  pythonImportsCheck = [ "gramps_webapi" ];
+
+  meta = {
+    description = "RESTful web API for Gramps, the backend of Gramps Web";
+    homepage = "https://www.grampsweb.org/";
+    changelog = "https://github.com/gramps-project/gramps-web-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      jk
+    ];
+  };
+})
