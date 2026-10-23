From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Fri, 23 Oct 2026 07:23:46 +0000
Message-ID: <577695.patch.751977afa846@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/751977afa846ab6e7129b7e35eb655ac828c42e0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |  3 +++
 nixos/tests/litellm.nix                       |  1 +
 .../python-modules/litellm/default.nix        | 27 ++++++++++++++++---
 ...model-cost-map-retry-wait-for-import.patch | 18 +++++++++++++
 4 files changed, 45 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 722d369338ec..9ab4130fc393 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -208,6 +208,9 @@
   authentication layer before exposing it to other users.
 - `services.autobrr.secretFile` has been removed, as autobrr no longer uses a session secret since version 1.82.0. Remove the option from your configuration.
 
+- [`services.litellm`](#opt-services.litellm.enable) fails to start without a master key since `litellm` 1.104.0, which refuses to serve unauthenticated requests.
+  Set `LITELLM_MASTER_KEY` through [](#opt-services.litellm.environmentFile).
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
diff --git a/nixos/tests/litellm.nix b/nixos/tests/litellm.nix
index f41ccebcb638..1cff18d28a7b 100644
--- a/nixos/tests/litellm.nix
+++ b/nixos/tests/litellm.nix
@@ -11,6 +11,7 @@ in
       {
         services.litellm = {
           enable = true;
+          environment.LITELLM_MASTER_KEY = "sk-nixos-test";
         };
       };
   };
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index a092c0cddfbc..7bfa98c8a5b5 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -18,12 +18,16 @@
   fastapi-sso,
   fastuuid,
   fetchFromGitHub,
+  filelock,
   google-cloud-iam,
   google-cloud-kms,
+  google-cloud-speech,
   google-genai,
   grpcio,
   gunicorn,
   httpx,
+  httpx2,
+  huggingface-hub,
   importlib-metadata,
   inquirerpy,
   jinja2,
@@ -36,6 +40,7 @@
   opentelemetry-exporter-otlp,
   opentelemetry-sdk,
   orjson,
+  packaging,
   polars,
   prisma,
   prometheus-client,
@@ -58,6 +63,7 @@
   tiktoken,
   tokenizers,
   tomlkit,
+  typing-extensions,
   uvicorn,
   uvloop,
   websockets,
@@ -67,14 +73,14 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.102.1";
+  version = "1.106.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-Mb5K0AmvS8N+Bya+i3BZTQtu4BWYcdgk3UieJ8xET7w=";
+    hash = "sha256-WZP27aJWtGpvCTHQShE/ufqp/MerqTM2dTTVj1T9EfI=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -91,9 +97,14 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-zbDWVIg0ly+VP9t9eA/md0CxUKCKBJWHLgG13EUZ4rY=";
+    hash = "sha256-jOR+k7iKF+/TTx2qc7vLBvIoew+bPY8c/tXeFGBywgM=";
   };
 
+  patches = [
+    # fix import race when offline
+    ./model-cost-map-retry-wait-for-import.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "maturin==1.15.0" "maturin==${maturin.version}"
@@ -104,17 +115,23 @@ buildPythonPackage rec {
     boto3
     click
     fastuuid
+    filelock
     httpx
+    huggingface-hub
     importlib-metadata
     jinja2
     jsonschema
     openai
+    packaging
     pydantic
     pydantic-settings
     python-dotenv
+    pyyaml
     tiktoken
     tokenizers
-  ];
+    typing-extensions
+  ]
+  ++ httpx.optional-dependencies.http2;
 
   optional-dependencies = {
     proxy = [
@@ -127,6 +144,7 @@ buildPythonPackage rec {
       fastapi
       fastapi-sso
       gunicorn
+      httpx2
       inquirerpy
       # FIXME package litellm-enterprise
       # FIXME package litellm-proxy-extras
@@ -166,6 +184,7 @@ buildPythonPackage rec {
       # FIXME package ddtrace
       # FIXME package detect-secrets
       # FIXME package google-cloud-aiplatform
+      google-cloud-speech
       google-genai
       grpcio
       langfuse
diff --git a/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch b/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch
new file mode 100644
index 000000000000..464f17e958a0
--- /dev/null
+++ b/pkgs/development/python-modules/litellm/model-cost-map-retry-wait-for-import.patch
@@ -0,0 +1,18 @@
+--- a/litellm/litellm_core_utils/get_model_cost_map.py
++++ b/litellm/litellm_core_utils/get_model_cost_map.py
+@@ -577,6 +577,7 @@
+     first_outcome: _FetchAttemptRetryable,
+ ) -> None:
+     try:
++        _litellm_import_complete.wait()
+         first_wait: Final = _next_retry_wait(outcome=first_outcome, attempt=1, max_attempts=max_attempts, rng=rng)
+         if isinstance(first_wait, ModelCostMapReloadUnavailable):
+             return
+@@ -596,7 +597,6 @@
+                 max_attempts,
+             )
+             return
+-        _litellm_import_complete.wait()
+         if not GetModelCostMap.validate_model_cost_map(
+             fetched_map=result.model_cost_map,
+             backup_model_count=GetModelCostMap._get_backup_model_count(),  # pyright: ignore[reportPrivateUsage]  # integrity cache
