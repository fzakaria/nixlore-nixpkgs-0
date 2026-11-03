From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.mqtt-vacuum-camera: init at 2026.10.0
Date: Tue, 03 Nov 2026 01:03:30 +0000
Message-ID: <582498.patch.dde4c5f3f9a6@nixpkgs.nixlore.dev>
In-Reply-To: <582498@nixpkgs.nixlore.dev>
References: <582498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582498/commits/dde4c5f3f9a688ca5c4aafea28dff2bb271fb30e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mqtt-vacuum-camera/package.nix            | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
new file mode 100644
index 000000000000..a3fe906d3ec4
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mqtt-vacuum-camera/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  valetudo-map-parser,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "sca075";
+  domain = "mqtt_vacuum_camera";
+  version = "2026.10.0";
+
+  src = fetchFromGitHub {
+    owner = "sca075";
+    repo = "mqtt_vacuum_camera";
+    tag = finalAttrs.version;
+    hash = "sha256-/xTjgIG6UOqbHNE7A2VYIeZcHVSG1vJdJiZWMjIj7d0=";
+  };
+
+  dependencies = [ valetudo-map-parser ];
+
+  meta = {
+    description = "Render MQTT-connected vacuum maps in Home Assistant";
+    homepage = "https://github.com/sca075/mqtt_vacuum_camera";
+    changelog = "https://github.com/sca075/mqtt_vacuum_camera/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
