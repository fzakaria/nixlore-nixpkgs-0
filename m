From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ha_mcp_tools: init at 6.6.1
Date: Fri, 13 Feb 2026 17:14:07 +0000
Message-ID: <490166.patch.a117886a8fb0@nixpkgs.nixlore.dev>
In-Reply-To: <490166@nixpkgs.nixlore.dev>
References: <490166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490166/commits/a117886a8fb0ee363d9c1544eb8e37f61b70108f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha_mcp_tools/package.nix                  | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
new file mode 100644
index 000000000000..675e0fc180e1
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "homeassistant-ai";
+  domain = "ha_mcp_tools";
+  version = "6.6.1";
+
+  src = fetchFromGitHub {
+    owner = "homeassistant-ai";
+    repo = "ha-mcp";
+    tag = "v${version}";
+    hash = "sha256-yAJbvfIH5ewRTip8whbOKxE479qAihESaiLFTnhpRkY=";
+  };
+
+  meta = {
+    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${version}";
+    description = "Home Assistant custom component for the MCP (Model Context Protocol) server";
+    homepage = "https://github.com/homeassistant-ai/ha-mcp";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
