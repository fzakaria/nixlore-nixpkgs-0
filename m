From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] home-assistant-custom-components.llm_intents: 1.8.3 -> 1.9.0
Date: Wed, 05 Aug 2026 17:38:45 +0000
Message-ID: <549606.patch.0f9306ad07fc@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/0f9306ad07fc211b4314c4f6eb9ee40134e601c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/skye-harris/llm_intents/releases/tag/1.9.0
---
 .../custom-components/llm_intents/package.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index 0731b72a3a5f..4ce6354b151d 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.8.3";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-WqPemaBKTiOiO3nT0PDQqhRMjvLAA3WNOGM1stbapBE=";
+    hash = "sha256-onmRRRJXxFf9DW0mwuNgZhu2VVTNzd8+E4s1y6+FDDs=";
   };
 
   dependencies = [
@@ -34,6 +34,12 @@ buildHomeAssistantComponent (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # API break
+    # HomeControlAPI._async_get_api_prompt() takes 2 positional arguments but 3 were given
+    "tests/test_home_control.py"
+  ];
+
   meta = {
     changelog = "https://github.com/skye-harris/llm_intents/releases/tag/${finalAttrs.src.tag}";
     description = "Exposes internet search tools for use by LLM-backed Assist in Home Assistant";
