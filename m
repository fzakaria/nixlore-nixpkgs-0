From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openai-tts: 3.10.2 -> 3.11, use github releases for update script
Date: Mon, 12 Oct 2026 13:17:15 +0000
Message-ID: <573194.patch.4ae935d55e4c@nixpkgs.nixlore.dev>
In-Reply-To: <573194@nixpkgs.nixlore.dev>
References: <573194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573194/commits/4ae935d55e4c5194862fe38df2d5f1da9c7bf552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sfortis/openai_tts/compare/v3.10.2...v3.11
Changelog: https://github.com/sfortis/openai_tts/releases/tag/v3.11
---
 .../custom-components/openai-tts/package.nix               | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
index a890ffe84d08..00eeb191b915 100644
--- a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  nix-update-script,
   pytestCheckHook,
   sentence-stream,
 }:
@@ -9,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sfortis";
   domain = "openai_tts";
-  version = "3.10.2";
+  version = "3.11";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "openai_tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EWccy3XtFHL8+jiZNXhkw3lDgcgcPumbdwH+sd+f49Y=";
+    hash = "sha256-eBSp1gKPB7NE2zJgs8+czdUrEN1qg7vsKSzr+5484pk=";
   };
 
   dependencies = [ sentence-stream ];
@@ -24,6 +25,8 @@ buildHomeAssistantComponent (finalAttrs: {
     pytestCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Custom TTS component for Home Assistant. Utilizes the OpenAI speech engine or any compatible endpoint to deliver high-quality speech";
     longDescription = ''
