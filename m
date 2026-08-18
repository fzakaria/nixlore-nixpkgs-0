From: "aquanjsw" <zhdlcc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.89.0 -> 1.97.0
Date: Tue, 18 Aug 2026 07:32:22 +0000
Message-ID: <553826.patch.57c0908d0c32@nixpkgs.nixlore.dev>
In-Reply-To: <553826@nixpkgs.nixlore.dev>
References: <553826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553826/commits/57c0908d0c32ec49ef1acabca8de357c5342e2c5
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.97.0
---
 .../python-modules/litellm/default.nix        | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index a1f46b4d323f..782e669fe596 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -24,9 +24,11 @@
   gunicorn,
   httpx,
   importlib-metadata,
+  inquirerpy,
   jinja2,
   jsonschema,
   langfuse,
+  maturin,
   mcp,
   openai,
   opentelemetry-api,
@@ -37,6 +39,7 @@
   prisma,
   prometheus-client,
   pydantic,
+  pydantic-settings,
   pyjwt,
   pynacl,
   pypdf,
@@ -47,11 +50,11 @@
   restrictedpython,
   rich,
   rq,
+  rustPlatform,
   sentry-sdk,
   soundfile,
   tiktoken,
   tokenizers,
-  uv-build,
   uvicorn,
   uvloop,
   websockets,
@@ -61,23 +64,38 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.89.0";
+  version = "1.97.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-tPw4cDqCQgyC8EoB5EPfui2gT+frjlSMOv95ntUXTWk=";
+    hash = "sha256-9nVVXRvtfxntAgSetCy66jfDpunR12DEIoQKAjSZn/4=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  cargoRoot = "litellm-rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-iwgIclG8BGeHDNtm686w2Rxe+9ddvBrz1sMfOBeuKK0=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build==0.11.8" "uv_build"
+      --replace-fail "maturin==1.9.4" "maturin==${maturin.version}"
   '';
 
-  build-system = [ uv-build ];
-
   dependencies = [
     aiohttp
     click
@@ -88,6 +106,7 @@ buildPythonPackage rec {
     jsonschema
     openai
     pydantic
+    pydantic-settings
     python-dotenv
     tiktoken
     tokenizers
@@ -104,6 +123,7 @@ buildPythonPackage rec {
       fastapi
       fastapi-sso
       gunicorn
+      inquirerpy
       # FIXME package litellm-enterprise
       # FIXME package litellm-proxy-extras
       mcp
