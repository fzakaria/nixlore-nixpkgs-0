From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hindsight-api-slim: init at 0.8.4
Date: Wed, 22 Jul 2026 16:34:28 +0000
Message-ID: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
In-Reply-To: <544604@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604/commits/f2fb02908233601df4be5c973e894132043527b1
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hindsight is a semantic agent-memory server exposing retain/recall/reflect operations over a PostgreSQL-backed store. This adds the slim core distribution (the hindsight_api module plus the hindsight-api/hindsight-worker/hindsight-local-mcp/hindsight-admin entry points) without the local-ML, local-LLM, ONNX, Oracle or embedded-DB extras, whose dependencies are not yet in nixpkgs. Homepage: https://github.com/vectorize-io/hindsight

Assisted-by: Z.Ai/GLM
---
 .../hindsight-api-slim/default.nix            | 221 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 223 insertions(+)
 create mode 100644 pkgs/development/python-modules/hindsight-api-slim/default.nix

diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
new file mode 100644
index 000000000000..3b7d0ef14468
--- /dev/null
+++ b/pkgs/development/python-modules/hindsight-api-slim/default.nix
@@ -0,0 +1,221 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  runCommand,
+  # Core runtime dependencies (propagated); floors relaxed via pythonRelaxDeps.
+  aiohttp,
+  alembic,
+  anthropic,
+  asyncpg,
+  authlib,
+  boto3,
+  claude-agent-sdk,
+  cohere,
+  croniter,
+  cryptography,
+  dateparser,
+  fastapi,
+  fastmcp,
+  filelock,
+  google-auth,
+  google-genai,
+  greenlet,
+  httpx,
+  langchain-core,
+  langchain-text-splitters,
+  langsmith,
+  litellm,
+  markitdown,
+  obstore,
+  openai,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-exporter-prometheus,
+  opentelemetry-instrumentation-fastapi,
+  opentelemetry-sdk,
+  opentelemetry-semantic-conventions,
+  orjson,
+  pgvector,
+  pillow,
+  protobuf,
+  psycopg2-binary,
+  pyasn1,
+  pydantic,
+  pygments,
+  pyjwt,
+  python-dateutil,
+  python-dotenv,
+  python-multipart,
+  rich,
+  sqlalchemy,
+  tiktoken,
+  tornado,
+  typer,
+  urllib3,
+  uvicorn,
+  uvloop,
+  wsproto,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hindsight-api-slim";
+  version = "0.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vectorize-io";
+    repo = "hindsight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w6diZVKzRaRxrr0G3EOqA2nAl4r5VkQfepUZz8b7YJ8=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/hindsight-api-slim";
+
+  build-system = [ hatchling ];
+
+  # Floors relaxed to whatever nixpkgs ships; nixpkgs is at or above every
+  # CVE-fixing floor upstream pins (e.g. cryptography>=48.0.1 for
+  # GHSA-537c-gmf6-5ccf). Re-evaluate on revbump.
+  pythonRelaxDeps = [
+    "aiohttp"
+    "alembic"
+    "anthropic"
+    "asyncpg"
+    "authlib"
+    "boto3"
+    "claude-agent-sdk"
+    "cohere"
+    "croniter"
+    "cryptography"
+    "dateparser"
+    "fastapi"
+    "fastmcp"
+    "filelock"
+    "google-auth"
+    "google-genai"
+    "greenlet"
+    "httpx"
+    "langchain-core"
+    "langchain-text-splitters"
+    "langsmith"
+    "litellm"
+    "markitdown"
+    "obstore"
+    "openai"
+    "opentelemetry-api"
+    "opentelemetry-exporter-otlp-proto-http"
+    "opentelemetry-exporter-prometheus"
+    "opentelemetry-instrumentation-fastapi"
+    "opentelemetry-sdk"
+    "opentelemetry-semantic-conventions"
+    "orjson"
+    "pgvector"
+    "pillow"
+    "protobuf"
+    "psycopg2-binary"
+    "pyasn1"
+    "pydantic"
+    "pygments"
+    "pyjwt"
+    "python-dateutil"
+    "python-dotenv"
+    "python-multipart"
+    "rich"
+    "sqlalchemy"
+    "tiktoken"
+    "tornado"
+    "typer"
+    "urllib3"
+    "uvicorn"
+    "uvloop"
+    "wsproto"
+  ];
+
+  dependencies = [
+    aiohttp
+    alembic
+    anthropic
+    asyncpg
+    authlib
+    boto3
+    claude-agent-sdk
+    cohere
+    croniter
+    cryptography
+    dateparser
+    fastapi
+    fastmcp
+    filelock
+    google-auth
+    google-genai
+    greenlet
+    httpx
+    langchain-core
+    langchain-text-splitters
+    langsmith
+    litellm
+    markitdown
+    obstore
+    openai
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-exporter-prometheus
+    opentelemetry-instrumentation-fastapi
+    opentelemetry-sdk
+    opentelemetry-semantic-conventions
+    orjson
+    pgvector
+    pillow
+    protobuf
+    psycopg2-binary
+    pyasn1
+    pydantic
+    pygments
+    pyjwt
+    python-dateutil
+    python-dotenv
+    python-multipart
+    rich
+    sqlalchemy
+    tiktoken
+    tornado
+    typer
+    urllib3
+    uvicorn
+    uvloop
+    wsproto
+  ];
+
+  # Upstream [all] extras omitted: local-ml/local-onnx need transformers>=5.5
+  # (unsatisfiable in nixpkgs), local-llm needs llama-cpp-python, embedded-db
+  # needs pg0-embedded — none packaged. Add to optional-dependencies once deps resolve.
+
+  # Upstream tests need a live PostgreSQL + LLM credentials; closure is
+  # covered by passthru.tests.
+  doCheck = false;
+
+  passthru.tests = {
+    import-test = finalAttrs.finalPackage.overrideAttrs {
+      doCheck = true;
+      pythonImportsCheck = [ "hindsight_api" ];
+    };
+    cli-help =
+      runCommand "${finalAttrs.pname}-cli-help-test"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          hindsight-api --help
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Semantic agent memory API server with retain, recall and reflect operations";
+    homepage = "https://github.com/vectorize-io/hindsight";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+    # mainProgram omitted: slim ships four console scripts
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1422960c85c9..bef1eb2b6ca3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7681,6 +7681,8 @@ self: super: with self; {
 
   hikvision = callPackage ../development/python-modules/hikvision { };
 
+  hindsight-api-slim = callPackage ../development/python-modules/hindsight-api-slim { };
+
   hiredis = callPackage ../development/python-modules/hiredis { };
 
   hiro = callPackage ../development/python-modules/hiro { };
