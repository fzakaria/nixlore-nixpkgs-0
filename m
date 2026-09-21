From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solis_modbus: init at 4.2.6
Date: Mon, 21 Sep 2026 17:01:48 +0000
Message-ID: <565605.patch.2b0060832de7@nixpkgs.nixlore.dev>
In-Reply-To: <565605@nixpkgs.nixlore.dev>
References: <565605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565605/commits/2b0060832de76f709f19ac6510a7c9380cc9c001
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../solis_modbus/package.nix                  | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
new file mode 100644
index 000000000000..7f188d79a90c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pymodbus,
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "Pho3niX90";
+  domain = "solis_modbus";
+  version = "4.2.6";
+
+  src = fetchFromGitHub {
+    owner = "Pho3niX90";
+    repo = "solis_modbus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M8ECmFdujnlSVVWckdTEwDAWFFl9yzbTIqK9hMxClpk=";
+  };
+
+  dependencies = [
+    pymodbus
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Home Assistant integration for Solis inverters";
+    homepage = "https://github.com/Pho3niX90/solis_modbus";
+    changelog = "https://github.com/Pho3niX90/solis_modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
