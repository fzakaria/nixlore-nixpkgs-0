From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bambu_lab: init at 2.2.26
Date: Mon, 19 Oct 2026 11:14:06 +0000
Message-ID: <575956.patch.d0f041f89f68@nixpkgs.nixlore.dev>
In-Reply-To: <575956@nixpkgs.nixlore.dev>
References: <575956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575956/commits/d0f041f89f685a729261e9d2304b545b0a088588
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/bambu_lab/package.nix   | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
new file mode 100644
index 000000000000..a891d7d60a0f
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/bambu_lab/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  beautifulsoup4,
+  homeassistant,
+  paho-mqtt,
+  pillow,
+  pytestCheckHook,
+  python-dateutil,
+  requests,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "greghesp";
+  domain = "bambu_lab";
+  version = "2.2.26";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "ha-bambulab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9KsIzem7BjImUW+BTnAUYJ7CnU5bFpet7D2HhmOwTbA=";
+  };
+
+  dependencies = [ beautifulsoup4 ];
+
+  nativeCheckInputs = [
+    paho-mqtt
+    pillow
+    pytestCheckHook
+    python-dateutil
+    requests
+  ]
+  ++ (homeassistant.getPackages "ssdp" homeassistant.python3Packages);
+
+  disabledTestPaths = [
+    # tests the release translation script, fails with NameErrors but is also not run by upstream CI either
+    "tests/test_auto_translate.py"
+  ];
+
+  meta = {
+    description = "Home Assistant integration for Bambu Lab 3D printers";
+    longDescription = ''
+      Bambu Lab depends on `ffmpeg` and `mqtt`, example how to setup in NixOS `configuration.nix`:
+
+      ```
+      { config, lib, pkgs, ... }:
+      {
+        services.home-assistant = {
+          customComponents = [ pkgs.home-assistant-custom-components.bambu_lab ];
+          extraComponents = [ "ffmpeg" "mqtt" ];
+        };
+      }
+      ```
+    '';
+    homepage = "https://github.com/greghesp/ha-bambulab";
+    changelog = "https://github.com/greghesp/ha-bambulab/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
