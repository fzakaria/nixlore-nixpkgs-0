From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.elevenlabs_tts: drop
Date: Mon, 12 Jan 2026 14:52:24 +0000
Message-ID: <479378.patch.ee8a02dd63cb@nixpkgs.nixlore.dev>
In-Reply-To: <479378@nixpkgs.nixlore.dev>
References: <479378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479378/commits/ee8a02dd63cb29645cc78b51d54a9a2343269b0e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was deprecated in favor of the official integration available
directly in Home Assistant.
---
 .../elevenlabs_tts/package.nix                | 26 -------------------
 1 file changed, 26 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
deleted file mode 100644
index 087c5bd5b149..000000000000
--- a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "carleeno";
-  domain = "elevenlabs_tts";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    owner = "carleeno";
-    repo = "elevenlabs_tts";
-    tag = version;
-    hash = "sha256-/hszK5J1iGB46WfmCCK9/F0JOR405gplMwVC4niAqig=";
-  };
-
-  meta = {
-    changelog = "https://github.com/carleeno/elevenlabs_tts/releases/tag/${version}";
-    description = "Home Assistant Eleven Labs TTS Integration";
-    homepage = "https://github.com/carleeno/elevenlabs_tts";
-    maintainers = with lib.maintainers; [ mindstorms6 ];
-    license = lib.licenses.asl20;
-  };
-}
