From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.illuminance: init at 5.8.1
Date: Wed, 04 Nov 2026 00:10:04 +0000
Message-ID: <582907.patch.dda41e2dc7b3@nixpkgs.nixlore.dev>
In-Reply-To: <582907@nixpkgs.nixlore.dev>
References: <582907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582907/commits/dda41e2dc7b3bd200ccc9c4dd32d08e773caaabe
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/illuminance/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/illuminance/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
new file mode 100644
index 000000000000..28c43ecf572d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "pnbruckner";
+  domain = "illuminance";
+  version = "5.8.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-illuminance";
+    tag = version;
+    hash = "sha256-3wXoz9yzdhWJo5Un5SdUdk/hYssvaqdGAAuW6+QGbZk=";
+  };
+
+  meta = {
+    changelog = "https://github.com/pnbruckner/ha-illuminance/releases/tag/${version}";
+    description = "Estimate outdoor illuminance from weather data";
+    homepage = "https://github.com/pnbruckner/ha-illuminance";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
