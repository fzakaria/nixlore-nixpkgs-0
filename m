From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] home-assistant-custom-components.plant: init at 2026.2.1
Date: Wed, 11 Mar 2026 00:47:39 +0000
Message-ID: <498684.patch.4bf1c34fac38@nixpkgs.nixlore.dev>
In-Reply-To: <498684@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684/commits/4bf1c34fac38050630b2ff897e76a2c4ca644a73
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/plant/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/plant/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
new file mode 100644
index 000000000000..46a6c3e5e30b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  async-timeout,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "olen";
+  domain = "plant";
+  version = "2026.2.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant-plant";
+    tag = "v${version}";
+    hash = "sha256-nWZFywMTw3seEAERekzMeLRPceqMl1s7VXujNz0+6zI=";
+  };
+
+  dependencies = [
+    async-timeout
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Alternative Plant component of home assistant";
+    homepage = "https://github.com/Olen/homeassistant-plant";
+    changelog = "https://github.com/Olen/homeassistant-plant/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
