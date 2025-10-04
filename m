From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] home-assistant-custom-components.hildebrand_glow_ihd: init at 1.8.0
Date: Sat, 04 Oct 2025 14:58:58 +0000
Message-ID: <448555.patch.60bfa442ee70@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/60bfa442ee707c64be4f1aed4e5fd3fcd50062e0
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hildebrand_glow_ihd/package.nix           | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
new file mode 100644
index 000000000000..68cd1f9464f9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "megakid";
+  domain = "hildebrand_glow_ihd";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha_hildebrand_glow_ihd_mqtt";
+    tag = "v${version}";
+    hash = "sha256-13NmNHaCYDZkWK5uqKeTZlB84UuThNLOAYaPS4QfTKY=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/megakid/ha_hildebrand_glow_ihd_mqtt/releases/tag/${src.tag}";
+    description = "Home Assistant integration for local MQTT Hildebrand Glow IHD";
+    homepage = "https://github.com/megakid/ha_hildebrand_glow_ihd_mqtt";
+    maintainers = with lib.maintainers; [ CodedNil ];
+  };
+}
