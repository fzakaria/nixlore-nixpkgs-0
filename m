From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] treewide: disable python bulk updater for monorepo Arize-ai/openinference
Date: Fri, 18 Sep 2026 19:12:07 +0000
Message-ID: <564691.patch.145ba6f629d0@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/145ba6f629d0586a4a774af1efa96c59cd219c2b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                             | 6 +++++-
 .../openinference-instrumentation-openai/default.nix        | 6 +++++-
 .../openinference-instrumentation/default.nix               | 6 +++++-
 .../openinference-semantic-conventions/default.nix          | 6 +++++-
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openinference-instrumentation-claude-agent-sdk/default.nix b/pkgs/development/python-modules/openinference-instrumentation-claude-agent-sdk/default.nix
index 102f23964b73..76c1624fd21c 100644
--- a/pkgs/development/python-modules/openinference-instrumentation-claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/openinference-instrumentation-claude-agent-sdk/default.nix
@@ -62,7 +62,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "openinference.instrumentation.claude_agent_sdk" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "OpenInference Claude Agent SDK Instrumentation";
diff --git a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
index 60e327ed4294..799e08901d73 100644
--- a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
+++ b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
@@ -72,7 +72,11 @@ buildPythonPackage (finalAttrs: {
     "test_tool_calls"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "OpenInference OpenAI SDK Instrumentation";
diff --git a/pkgs/development/python-modules/openinference-instrumentation/default.nix b/pkgs/development/python-modules/openinference-instrumentation/default.nix
index bd2981a3e088..780bebdba91e 100644
--- a/pkgs/development/python-modules/openinference-instrumentation/default.nix
+++ b/pkgs/development/python-modules/openinference-instrumentation/default.nix
@@ -57,7 +57,11 @@ buildPythonPackage (finalAttrs: {
     "TestTracerLLMDecorator"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "OpenTelemetry Instrumentation for AI Observability";
diff --git a/pkgs/development/python-modules/openinference-semantic-conventions/default.nix b/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
index 8ca353bb7b2c..37794ebe4de5 100644
--- a/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
+++ b/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
@@ -33,7 +33,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "openinference.semconv" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "OpenTelemetry Semantic Conventions for AI Observability";
