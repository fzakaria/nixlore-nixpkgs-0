From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hcl_lighting: init at 0.9.3
Date: Wed, 04 Nov 2026 00:10:07 +0000
Message-ID: <582908.patch.0a999c5a70c2@nixpkgs.nixlore.dev>
In-Reply-To: <582908@nixpkgs.nixlore.dev>
References: <582908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582908/commits/0a999c5a70c292c1816e01c1a8e7410c008b7e4f
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../hcl_lighting/package.nix                  | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix
new file mode 100644
index 000000000000..3edd9e871d84
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-freezegun,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Ecronika";
+  domain = "hcl_lighting";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha_hcl";
+    tag = "v${version}";
+    hash = "sha256-u7nFyKZI/i/ChRDHU7Pa2bwuRuZffLm1vi+pkP0lYuw=";
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-freezegun
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  # The frontend tests drive a browser.
+  disabledTestPaths = [ "tests_frontend" ];
+
+  meta = {
+    changelog = "https://github.com/Ecronika/ha_hcl/releases/tag/v${version}";
+    description = "Human Centric Lighting integration";
+    homepage = "https://github.com/Ecronika/ha_hcl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
