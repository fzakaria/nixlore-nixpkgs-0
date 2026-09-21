From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.anker_solix_official: init at 1.5.0
Date: Mon, 21 Sep 2026 12:17:07 +0000
Message-ID: <565522.patch.0c654fe35a0d@nixpkgs.nixlore.dev>
In-Reply-To: <565522@nixpkgs.nixlore.dev>
References: <565522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565522/commits/0c654fe35a0d9b0c0c13083c04893b560a2ba8c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anker_solix_official/package.nix          | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
new file mode 100644
index 000000000000..9162dafc5808
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pymodbus,
+  pyyaml,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "anker-charging";
+  domain = "anker_solix_official";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "anker-charging";
+    repo = "ha-anker-solix-official";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zYjC4z+IMUgOfwmpWAqmmUyMDeS9IqchNAtg4EPo1wQ=";
+  };
+
+  dependencies = [
+    pymodbus
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # https://github.com/anker-charging/ha-anker-solix-official/issues/115
+    "test_uses_new_api_when_available_with_both_required_args"
+    "test_falls_back_to_deprecated_api_when_new_api_absent"
+    # pytest_homeassistant_custom_component.plugins.HASocketBlockedError: A test tried to use socket.socket.
+    "test_creates_client_lazily_when_none"
+  ];
+
+  meta = {
+    description = "Official Home Assistant integration for Anker Solix devices via local Modbus TCP";
+    homepage = "https://github.com/anker-charging/ha-anker-solix-official";
+    changelog = "https://github.com/anker-charging/ha-anker-solix-official/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
