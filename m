From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.elegoo_printer: init at 2.3.5
Date: Mon, 27 Oct 2025 02:53:54 +0000
Message-ID: <456064.patch.c949fa8b9516@nixpkgs.nixlore.dev>
In-Reply-To: <456064@nixpkgs.nixlore.dev>
References: <456064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456064/commits/c949fa8b95164cc8ed3209bf3aadd00d3653badd
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elegoo_printer/package.nix                | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
new file mode 100644
index 000000000000..61489addccf4
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+
+  # dependencies
+  colorlog,
+  loguru,
+  websocket-client,
+  websockets,
+
+  # tests
+  pytestCheckHook,
+  aiohttp,
+  home-assistant,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "danielcherubini";
+  domain = "elegoo_printer";
+  version = "2.3.5";
+
+  src = fetchFromGitHub {
+    owner = "danielcherubini";
+    repo = "elegoo-homeassistant";
+    tag = "v${version}";
+    hash = "sha256-Ekt19lfn0DdedMFhJDDUkqsv7vjS96+lAhWveag6EeE=";
+  };
+
+  dependencies = [
+    colorlog
+    loguru
+    websocket-client
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    aiohttp
+    home-assistant
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v${version}";
+    description = "Home Assistant integration for Elegoo 3D printers using the SDCP protocol";
+    homepage = "https://github.com/danielcherubini/elegoo-homeassistant";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      typedrat
+    ];
+  };
+}
