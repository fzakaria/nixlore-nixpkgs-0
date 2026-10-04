From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.philips-sonicare-ble: init at 0.31.0
Date: Sun, 04 Oct 2026 23:45:45 +0000
Message-ID: <570319.patch.be430a7fec54@nixpkgs.nixlore.dev>
In-Reply-To: <570319@nixpkgs.nixlore.dev>
References: <570319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570319/commits/be430a7fec549b56516871937a0816452fe3591f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../philips-sonicare-ble/package.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
new file mode 100644
index 000000000000..1c69c0dd82a7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -0,0 +1,35 @@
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
+  version = "0.31.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "philips_sonicare_ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MzNa2ZNAqlCD6o4c1Gy8B8B1tdrfeoZevREB0Q91GFM=";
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
+    homepage = "https://github.com/mtheli/philips_sonicare_ble";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+})
