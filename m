From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Wed, 04 Nov 2026 00:10:10 +0000
Message-ID: <582909.patch.6a059255d4de@nixpkgs.nixlore.dev>
In-Reply-To: <582909@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909/commits/6a059255d4de5eb38c86f47945848656cc07f1f8
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/poise/package.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/poise/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
new file mode 100644
index 000000000000..71e0243dc678
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/poise/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  home-assistant-frontend,
+  hypothesis,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytest9_0CheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Ecronika";
+  domain = "poise";
+  version = "0.196.2";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "poise-thermostat";
+    tag = "v${version}";
+    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
+  };
+
+  nativeCheckInputs = [
+    home-assistant-frontend
+    hypothesis
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytest9_0CheckHook
+  ];
+
+  # Upstream passes these on the command line for the glue suite.
+  pytestFlags = [
+    "-o"
+    "asyncio_mode=auto"
+    "-o"
+    "asyncio_default_fixture_loop_scope=function"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Ecronika/poise-thermostat/releases/tag/v${version}";
+    description = "Self-learning, norm-based thermostat integration";
+    homepage = "https://github.com/Ecronika/poise-thermostat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
