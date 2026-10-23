From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.litellm: package more optional dependencies
Date: Fri, 23 Oct 2026 07:23:58 +0000
Message-ID: <577695.patch.9dbb550f66ff@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/9dbb550f66ff9f956dd2babe2e36002cde527a11
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../python-modules/litellm/default.nix           | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index c30574978745..8475f811496c 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -4,6 +4,7 @@
   aiohttp,
   anthropic,
   apscheduler,
+  azure-ai-contentsafety,
   azure-identity,
   azure-keyvault-secrets,
   azure-storage-blob,
@@ -13,6 +14,7 @@
   buildPythonPackage,
   click,
   cryptography,
+  detect-secrets,
   expression,
   fastapi,
   fastapi-sso,
@@ -33,6 +35,7 @@
   jinja2,
   jsonschema,
   langfuse,
+  llm-sandbox,
   mcp,
   openai,
   opentelemetry-api,
@@ -52,6 +55,7 @@
   python-dotenv,
   python-multipart,
   pyyaml,
+  redisvl,
   resend,
   restrictedpython,
   rich,
@@ -172,16 +176,16 @@ buildPythonPackage (finalAttrs: {
       google-cloud-kms
       prisma
       psycopg
-      # FIXME package redisvl
+      redisvl
       resend
     ];
 
     proxy-runtime = [
       anthropic
-      # FIXME package azure-ai-contentsafety
+      azure-ai-contentsafety
       azure-storage-file-datalake
       # FIXME package ddtrace
-      # FIXME package detect-secrets
+      detect-secrets
       # FIXME package google-cloud-aiplatform
       google-cloud-speech
       google-genai
@@ -191,11 +195,13 @@ buildPythonPackage (finalAttrs: {
       opentelemetry-api
       opentelemetry-exporter-otlp
       opentelemetry-sdk
-      # FIXME package llm-sandbox
+      llm-sandbox
       prometheus-client
       pypdf
       sentry-sdk
-    ];
+    ]
+    # litellm's skills executor uses the default docker backend
+    ++ llm-sandbox.optional-dependencies.docker;
   };
 
   pythonImportsCheck = [ "litellm" ];
