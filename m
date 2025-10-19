From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openwb2mqtt: init at 0.3.1
Date: Sun, 19 Oct 2025 04:46:31 +0000
Message-ID: <453425.patch.e44066931783@nixpkgs.nixlore.dev>
In-Reply-To: <453425@nixpkgs.nixlore.dev>
References: <453425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453425/commits/e44066931783e8fc1841979e7427e401d0f23711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/openwb2mqtt/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix b/pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix
new file mode 100644
index 000000000000..7f3bf8391302
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/openwb2mqtt/package.nix
@@ -0,0 +1,43 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  freezegun,
+  homeassistant,
+  lib,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "a529987659852";
+  domain = "openwb2mqtt";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "openwb2mqtt";
+    tag = "v${version}";
+    hash = "sha256-C2q0Rql1gHfbMrTcK5lTABPjEIWz8P8Micoa/XmqBBE=";
+  };
+
+  nativeCheckInputs = [
+    freezegun
+    homeassistant
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+    syrupy
+  ];
+
+  preCheck = ''
+    export PYTHONPATH="${homeassistant.src}:$PYTHONPATH"
+  '';
+
+  meta = {
+    changelog = "https://github.com/a529987659852/openwb2mqtt/releases/tag/${src.tag}";
+    description = "Home Assistant Integration for openWB (Version 2)";
+    homepage = "https://github.com/a529987659852/openwb2mqtt";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
