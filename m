From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.philips-sonicare-ble: init at 0.32.1
Date: Tue, 03 Nov 2026 00:58:31 +0000
Message-ID: <582493.patch.287aaf40c888@nixpkgs.nixlore.dev>
In-Reply-To: <582493@nixpkgs.nixlore.dev>
References: <582493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582493/commits/287aaf40c888e0367035a5e40e401b8b0c7a34e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../philips-sonicare-ble/package.nix          | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
new file mode 100644
index 000000000000..9118466f0f2a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  homeassistant,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "mtheli";
+  domain = "philips_sonicare_ble";
+  version = "0.32.1";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "philips_sonicare_ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kVrWDjTwi7fi3ZyrmrRzqKuzkAQFNZIkDsvRtrBlQPY=";
+  };
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ]
+  ++ (homeassistant.getPackages "bluetooth" homeassistant.python3Packages);
+
+  meta = {
+    changelog = "https://github.com/mtheli/philips_sonicare_ble/releases/tag/${finalAttrs.src.tag}";
+    description = "Philips Sonicare BLE integration for Home Assistant";
+    longDescription = ''
+      This custom component depends on the bluetooth component, example how to setup in NixOS `configuration.nix`:
+
+      ```
+      { pkgs, ... }:
+      {
+        services.home-assistant = {
+          customComponents = [ pkgs.home-assistant-custom-components.philips-sonicare-ble ];
+          extraComponents = [ "bluetooth" ];
+        };
+      }
+      ```
+    '';
+    homepage = "https://github.com/mtheli/philips_sonicare_ble";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+})
