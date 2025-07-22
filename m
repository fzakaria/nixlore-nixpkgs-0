From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.roborock_custom_map: init at 0.1.1
Date: Tue, 22 Jul 2025 02:13:47 +0000
Message-ID: <427296.patch.82ae5ca2e0f4@nixpkgs.nixlore.dev>
In-Reply-To: <427296@nixpkgs.nixlore.dev>
References: <427296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427296/commits/82ae5ca2e0f42aec44a11985da3746b394c08d92
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../roborock_custom_map/package.nix           | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix b/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix
new file mode 100644
index 000000000000..82da77373fa5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Lash-L";
+  domain = "roborock_custom_map";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Lash-L";
+    repo = "RoborockCustomMap";
+    tag = version;
+    hash = "sha256-ZKaUTUTN0tTW8bks0TYixfmbEa7A7ERdJ+xZ365HEbU=";
+  };
+
+  meta = {
+    description = "This allows you to use the core Roborock integration with the Xiaomi Map Card";
+    homepage = "https://github.com/Lash-L/RoborockCustomMap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+}
