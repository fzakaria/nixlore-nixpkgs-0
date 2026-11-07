From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] models-dev: generate JSON schema of model ids and expose as passthru
Date: Sat, 07 Nov 2026 05:36:50 +0000
Message-ID: <584289.patch.f512ec50ac21@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/f512ec50ac219398203c5f600663fecd81b75759
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode with deepseek-v4-flash-free
(cherry picked from commit 306e98202057c477ed0335d7cc8b694df5eaa6e6)
---
 pkgs/by-name/mo/models-dev/generate-schema.ts | 34 +++++++++++++++++++
 pkgs/by-name/mo/models-dev/package.nix        | 16 +++++----
 2 files changed, 44 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/mo/models-dev/generate-schema.ts

diff --git a/pkgs/by-name/mo/models-dev/generate-schema.ts b/pkgs/by-name/mo/models-dev/generate-schema.ts
new file mode 100644
index 000000000000..61d1cc96ceda
--- /dev/null
+++ b/pkgs/by-name/mo/models-dev/generate-schema.ts
@@ -0,0 +1,34 @@
+#!/usr/bin/env bun
+
+// This script was built after:
+// https://github.com/anomalyco/models.dev/blob/e19e7c6719650b38712d432760eda2ae3136e796/packages/function/src/worker.ts#L67-L102
+
+import { readFileSync, writeFileSync } from "node:fs";
+
+const [, , apiPath, outPath] = process.argv;
+
+const providers = JSON.parse(readFileSync(apiPath, "utf8")) as Record<
+  string,
+  { models: Record<string, unknown> }
+>;
+
+const modelIds: string[] = [];
+for (const [providerId, provider] of Object.entries(providers)) {
+  for (const modelId of Object.keys(provider.models)) {
+    modelIds.push(`${providerId}/${modelId}`);
+  }
+}
+
+const schema = {
+  $schema: "https://json-schema.org/draft/2020-12/schema",
+  $id: "https://models.dev/model-schema.json",
+  $defs: {
+    Model: {
+      type: "string",
+      enum: modelIds.sort(),
+      description: "AI model identifier in provider/model format",
+    },
+  },
+};
+
+writeFileSync(outPath, `${JSON.stringify(schema, null, 2)}\n`);
diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 916eeea0a340..e2c684468081 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -85,6 +85,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     cd packages/web
     bun run ./script/build.ts
+    bun ${./generate-schema.ts} ./dist/_api.json ./dist/model-schema.json
 
     runHook postBuild
   '';
@@ -98,12 +99,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version=branch"
-      "--subpackage"
-      "node_modules"
-    ];
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--subpackage"
+        "node_modules"
+      ];
+    };
+    jsonschema = "${finalAttrs.finalPackage}/dist/model-schema.json";
   };
 
   meta = {
