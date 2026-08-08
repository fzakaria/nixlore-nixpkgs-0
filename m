From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.localthings: init at 0.20.0
Date: Sat, 08 Aug 2026 20:21:16 +0000
Message-ID: <550590.patch.ed3596f0109f@nixpkgs.nixlore.dev>
In-Reply-To: <550590@nixpkgs.nixlore.dev>
References: <550590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550590/commits/ed3596f0109f7fb8400c2cec5f333a62fb46b852
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mbillow/localthings

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 73779ccb0da39416dcaaa6df86595aa784d29bce)
---
 .../custom-components/localthings/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/localthings/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
new file mode 100644
index 000000000000..e5f89fc88e9b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
@@ -0,0 +1,42 @@
+{
+  buildHomeAssistantComponent,
+  cbor2,
+  fetchFromGitHub,
+  lib,
+  pyopenssl,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+  smartthings-local,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "mbillow";
+  domain = "localthings";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "mbillow";
+    repo = "localthings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aRmKp+1M8QaMe3xBp8FcdNRPgI8faW+7870K2ffLCwY=";
+  };
+
+  dependencies = [
+    cbor2
+    pyopenssl
+    smartthings-local
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/mbillow/localthings/releases/tag/${finalAttrs.src.tag}";
+    description = "Local-control Home Assistant component that authenticates to newer-firmware Samsung devices and talks over CoAP-DTLS";
+    homepage = "https://github.com/mbillow/localthings";
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    license = lib.licenses.mit;
+  };
+})
