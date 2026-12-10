From: "Juan Herruzo" <juan@herruzo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.litellm: 1.108.0 -> 1.113.0
Date: Thu, 10 Dec 2026 14:22:52 +0000
Message-ID: <600360.patch.aae060b5b65f@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360/commits/aae060b5b65f1a32ec0f60e09f671de89fbac100
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.113.0 is the first release whose Postgres path runs: 1.112.x imports
`prisma.builder`, a module no published prisma-client-py ships (0.15.0 is the
latest and provides `_builder.py`), so the proxy exits at startup whenever a
database is configured.

Forced by the release:
- cargoRoot moves to litellm/rust (upstream moved the pyo3 bridge).
- anyio becomes a direct dependency.
- The cost-map import-race patch no longer applies; upstream rewrote that code,
  and pythonImportsCheck now imports litellm in the sandbox without network.
- [project.scripts] points at litellm_cli, a package only the released wheel
  contains (.github/packaging/cli_package.py renames litellm/cli while building
  it). The sdist ships the same functions as litellm.cli.main, so the scripts
  are retargeted there instead of adding a second copy.

Assisted-by: pi 1.7.0 (deepseek-v4.1-flash, opencode-go)
---
 .../python-modules/litellm/default.nix        | 45 +++++++++++++++----
 ...model-cost-map-retry-wait-for-import.patch | 18 --------
 2 files changed, 36 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index e60264992dbe..e4d5f25a7344 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -2,8 +2,11 @@
   lib,
   a2a-sdk,
   aiohttp,
+  alembic,
   anthropic,
+  anyio,
   apscheduler,
+  audioop-lts,
   aws-lc,
   azure-ai-contentsafety,
   azure-identity,
@@ -37,6 +40,7 @@
   jinja2,
   jsonschema,
   langfuse,
+  ldap3,
   litellm-proxy-extras,
   llm-sandbox,
   mcp,
@@ -44,6 +48,7 @@
   openai,
   opentelemetry-api,
   opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation-fastapi,
   opentelemetry-sdk,
   orjson,
   packaging,
@@ -52,6 +57,7 @@
   prisma,
   prometheus-client,
   psycopg,
+  pycasbin,
   pydantic,
   pydantic-settings,
   pyjwt,
@@ -66,12 +72,15 @@
   rich,
   rq,
   rustPlatform,
+  semver,
   sentry-sdk,
   soundfile,
+  sqlalchemy,
   tiktoken,
   tokenizers,
   tomlkit,
   typing-extensions,
+  tzdata,
   uvicorn,
   uvloop,
   websockets,
@@ -81,14 +90,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm";
-  version = "1.108.0";
+  version = "1.113.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n30jJ/pDhCAhLTJuDOS+z8cXnvvVYkn4ETxVVR5uZuI=";
+    hash = "sha256-rowg4U3Si1Z5mTiuEhYn5w3us7yE0kT5t42rB2Kv+Hs=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -102,7 +111,8 @@ buildPythonPackage (finalAttrs: {
     oniguruma
   ];
 
-  cargoRoot = "litellm-rust";
+  # upstream moved the pyo3 bridge (pyproject [tool.maturin] manifest-path)
+  cargoRoot = "litellm/rust";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -111,20 +121,24 @@ buildPythonPackage (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-2Hok5ZKrpeyW/KuXdOuVB/vAdxdk4R6bamcqVQoCRmA=";
+    hash = "sha256-OslTc/HFWWtlmZCUoWpzCtVuC157OKtCpaiuUVgktUE=";
   };
 
-  patches = [
-    # fix import race when offline
-    ./model-cost-map-retry-wait-for-import.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "maturin==1.15.0" "maturin>=1.0,<2.0"
+
+    # The release pipeline renames litellm/cli to the top-level `litellm_cli`
+    # package while building the wheel (.github/packaging/cli_package.py), so the
+    # sdist declares console scripts that point at a module it does not contain.
+    # Both functions are identical; point the scripts at the shipped module
+    # instead of adding a second copy.
+    substituteInPlace pyproject.toml \
+      --replace-fail "litellm_cli.main:" "litellm.cli.main:"
   '';
 
   dependencies = [
+    anyio
     aiohttp
     boto3
     certifi
@@ -150,10 +164,14 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     proxy = [
+      alembic
+      # litellm-proxy is an opt-in Rust gateway binary wheel (no Python modules).
+      audioop-lts
       apscheduler
       azure-identity
       azure-storage-blob
       backoff
+      pycasbin
       cryptography
       expression
       fastapi
@@ -161,11 +179,17 @@ buildPythonPackage (finalAttrs: {
       gunicorn
       httpx2
       inquirerpy
+      ldap3
       # FIXME package litellm-enterprise
       litellm-proxy-extras
       mcp
+      opentelemetry-api
+      opentelemetry-exporter-otlp
+      opentelemetry-instrumentation-fastapi
+      opentelemetry-sdk
       orjson
       polars
+      psycopg
       pyjwt
       pynacl
       python-multipart
@@ -173,8 +197,11 @@ buildPythonPackage (finalAttrs: {
       restrictedpython
       rich
       rq
+      semver
       soundfile
+      sqlalchemy
       tomlkit
+      tzdata
       uvloop
       uvicorn
       websockets
diff --git a/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch b/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch
deleted file mode 100644
index 464f17e958a0..000000000000
--- a/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch
+++ /dev/null
@@ -1,18 +0,0 @@
---- a/litellm/litellm_core_utils/get_model_cost_map.py
-+++ b/litellm/litellm_core_utils/get_model_cost_map.py
-@@ -577,6 +577,7 @@
-     first_outcome: _FetchAttemptRetryable,
- ) -> None:
-     try:
-+        _litellm_import_complete.wait()
-         first_wait: Final = _next_retry_wait(outcome=first_outcome, attempt=1, max_attempts=max_attempts, rng=rng)
-         if isinstance(first_wait, ModelCostMapReloadUnavailable):
-             return
-@@ -596,7 +597,6 @@
-                 max_attempts,
-             )
-             return
--        _litellm_import_complete.wait()
-         if not GetModelCostMap.validate_model_cost_map(
-             fetched_map=result.model_cost_map,
-             backup_model_count=GetModelCostMap._get_backup_model_count(),  # pyright: ignore[reportPrivateUsage]  # integrity cache
