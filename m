From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ha_mcp_tools: inherit src & version from ha-mcp
Date: Wed, 17 Jun 2026 23:32:09 +0000
Message-ID: <532816.patch.42528d4e364e@nixpkgs.nixlore.dev>
In-Reply-To: <532816@nixpkgs.nixlore.dev>
References: <532816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532816/commits/42528d4e364ee4c7a52e98b150da25fa91096edc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/ha_mcp_tools/package.nix      | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index d7978dc91180..493d480c4d8a 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -1,22 +1,15 @@
 {
   lib,
   buildHomeAssistantComponent,
-  fetchFromGitHub,
+  ha-mcp,
   nix-update-script,
   ruamel-yaml,
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "homeassistant-ai";
   domain = "ha_mcp_tools";
-  version = "7.7.0";
-
-  src = fetchFromGitHub {
-    owner = "homeassistant-ai";
-    repo = "ha-mcp";
-    tag = "v${version}";
-    hash = "sha256-Gp4C3SRNkgv9GfLkVx/VCMp4/kCORHsp87IHcCaCPKk=";
-  };
+  inherit (ha-mcp) version src;
+  inherit (ha-mcp.src) owner;
 
   dependencies = [
     ruamel-yaml
