From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.blitzortung: init at 1.5.0
Date: Wed, 03 Jun 2026 15:00:25 +0000
Message-ID: <527609.patch.b8f04839e9f3@nixpkgs.nixlore.dev>
In-Reply-To: <527609@nixpkgs.nixlore.dev>
References: <527609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527609/commits/b8f04839e9f39e02300429aaa8ab13d3e53f5b88
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/blitzortung/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/blitzortung/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
new file mode 100644
index 000000000000..3982a1142782
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  paho-mqtt,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "mrk-its";
+  domain = "blitzortung";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "mrk-its";
+    repo = "homeassistant-blitzortung";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hed7XBBV7LID12Md0FWA0KkAjEH0RB7MQ1XJOm0W3sw=";
+  };
+
+  dependencies = [
+    paho-mqtt
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # 2026.5.0 compat issue
+    "test_connect_with_server_stats"
+  ];
+
+  meta = {
+    description = "Custom Component for fetching lightning data from blitzortung.org";
+    homepage = "https://github.com/mrk-its/homeassistant-blitzortung";
+    changelog = "https://github.com/mrk-its/homeassistant-blitzortung/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
