From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ha_mcp_tools: restrict update script to release versions
Date: Sun, 15 Feb 2026 02:52:36 +0000
Message-ID: <490553.patch.4ec7062e1113@nixpkgs.nixlore.dev>
In-Reply-To: <490553@nixpkgs.nixlore.dev>
References: <490553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490553/commits/4ec7062e1113557e078229dfadc849da43e77c82
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same fix as the previous commit for the standalone ha-mcp package.
The upstream repo tags dev builds (v6.6.1.dev211) alongside releases,
causing the update bot to open unwanted PRs (e.g. #490375).

Add a --version-regex that matches only three-segment release versions.
---
 .../custom-components/ha_mcp_tools/package.nix               | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index 675e0fc180e1..c5ed20e7c1ca 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildHomeAssistantComponent rec {
@@ -16,6 +17,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-yAJbvfIH5ewRTip8whbOKxE479qAihESaiLFTnhpRkY=";
   };
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   meta = {
     changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${version}";
     description = "Home Assistant custom component for the MCP (Model Context Protocol) server";
