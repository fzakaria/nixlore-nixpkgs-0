From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openai-tts: init at 3.9.1
Date: Mon, 07 Sep 2026 14:07:13 +0000
Message-ID: <560898.patch.6547164ba88d@nixpkgs.nixlore.dev>
In-Reply-To: <560898@nixpkgs.nixlore.dev>
References: <560898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560898/commits/6547164ba88d31d24277f155c6aeeeeb6d258fcc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/openai-tts/package.nix  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/openai-tts/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
new file mode 100644
index 000000000000..2369a961b870
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytestCheckHook,
+  sentence-stream,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "sfortis";
+  domain = "openai_tts";
+  version = "3.9.1";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "openai_tts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hpGKSUMJuW2XSAGuqmCIXTtN4Qh2nwOFJWAg5X9JljA=";
+  };
+
+  dependencies = [ sentence-stream ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Custom TTS component for Home Assistant. Utilizes the OpenAI speech engine or any compatible endpoint to deliver high-quality speech";
+    longDescription = ''
+      OpenAI TTS for Home Assistant depends on ffmpeg component, example how to setup in NixOS `configuration.nix`:
+
+      ```
+      { pkgs, ... }:
+      {
+        services.home-assistant = {
+          customComponents = [ pkgs.home-assistant-custom-components.openai-tts ];
+          extraComponents = [ "ffmpeg" ];
+        };
+      }
+      ```
+    '';
+    homepage = "https://github.com/sfortis/openai_tts";
+    changelog = "https://github.com/sfortis/openai_tts/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Only;
+  };
+})
