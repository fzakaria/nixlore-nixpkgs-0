From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ha_mcp_tools: inherit meta from ha-mcp
Date: Mon, 22 Jun 2026 01:43:45 +0000
Message-ID: <534099.patch.d7e5ca853c3e@nixpkgs.nixlore.dev>
In-Reply-To: <534099@nixpkgs.nixlore.dev>
References: <534099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534099/commits/d7e5ca853c3ed73f0273dab248211e0bf3629ccb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/ha_mcp_tools/package.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index 493d480c4d8a..17f633b41ba7 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -6,7 +6,7 @@
   ruamel-yaml,
 }:
 
-buildHomeAssistantComponent rec {
+buildHomeAssistantComponent {
   domain = "ha_mcp_tools";
   inherit (ha-mcp) version src;
   inherit (ha-mcp.src) owner;
@@ -23,10 +23,12 @@ buildHomeAssistantComponent rec {
   };
 
   meta = {
-    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${version}";
+    inherit (ha-mcp.meta)
+      changelog
+      homepage
+      license
+      maintainers
+      ;
     description = "Home Assistant custom component for the MCP (Model Context Protocol) server";
-    homepage = "https://github.com/homeassistant-ai/ha-mcp";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
   };
 }
