From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.dreo: init at 1.3.3
Date: Wed, 01 Oct 2025 11:35:17 +0000
Message-ID: <447707.patch.1e106f645359@nixpkgs.nixlore.dev>
In-Reply-To: <447707@nixpkgs.nixlore.dev>
References: <447707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447707/commits/1e106f6453598e425cca89790fc0cd33d7666da2
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/dreo/package.nix        | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/dreo/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/dreo/package.nix b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
new file mode 100644
index 000000000000..db0587b33b7f
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  nix-update-script,
+  websockets,
+  # Test dependencies
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "JeffSteinbok";
+  domain = "dreo";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "hass-dreo";
+    tag = "v${version}";
+    hash = "sha256-eAgqjAXNAY8kr7+49q+tikW3bDBJ0N0Rh5WJwzLYr8I=";
+  };
+
+  dependencies = [ websockets ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/JeffSteinbok/hass-dreo/releases/tag/${src.tag}";
+    description = "Dreo Smart Device Integration for Home Assistant";
+    homepage = "https://github.com/JeffSteinbok/hass-dreo";
+    maintainers = with lib.maintainers; [ CodedNil ];
+    license = lib.licenses.mit;
+  };
+}
