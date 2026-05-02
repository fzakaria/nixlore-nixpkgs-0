From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ecoflow_ble: init at 0.8.5
Date: Sat, 02 May 2026 19:48:56 +0000
Message-ID: <515950.patch.f03f1bfed0a3@nixpkgs.nixlore.dev>
In-Reply-To: <515950@nixpkgs.nixlore.dev>
References: <515950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515950/commits/f03f1bfed0a386c4480855da4a8612ff19dba783
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/ecoflow_ble/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
new file mode 100644
index 000000000000..080708954304
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  bleak,
+  bleak-retry-connector,
+  crc,
+  ecdsa,
+  jsonpath-ng,
+  protobuf6,
+  pycryptodome,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-mock,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "rabits";
+  domain = "ef_ble";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "rabits";
+    repo = "ha-ef-ble";
+    tag = "v${version}";
+    hash = "sha256-hqwsoG8BkB16zR5MX3NNltEQAZR0ZhVFNXSqDsvep+0=";
+  };
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+    ecdsa
+    crc
+    protobuf6
+    pycryptodome
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-mock
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/rabits/ha-ef-ble/releases/tag/v${version}";
+    description = "Home Assistant component for EcoFlow BLE devices (local)";
+    homepage = "https://github.com/rabits/ha-ef-ble";
+    maintainers = with lib.maintainers; [ implr ];
+    license = lib.licenses.asl20;
+  };
+}
