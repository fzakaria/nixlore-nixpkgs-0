From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hassette: init at 0.5.0
Date: Wed, 04 Nov 2026 00:26:33 +0000
Message-ID: <582924.patch.38c329e1b14a@nixpkgs.nixlore.dev>
In-Reply-To: <582924@nixpkgs.nixlore.dev>
References: <582924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582924/commits/38c329e1b14a18e273d6003a11fb9136ce3752b6
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/hassette/package.nix    | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hassette/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
new file mode 100644
index 000000000000..13a0eaa79379
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  hassette-client,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "NodeJSmith";
+  domain = "hassette";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "hass-hassette";
+    tag = "v${version}";
+    hash = "sha256-KEPIgZ+2M2xcd55O0QvjTapjuz2iPvG5xsXjY+dV2BM=";
+  };
+
+  # Match on the package name, not the pinned version: the pin moves with every
+  # upstream release, and this has to keep working when the package is bumped.
+  postPatch = ''
+    substituteInPlace custom_components/hassette/manifest.json \
+      --replace-fail '"hassette-client==' '"hassette-client>='
+  '';
+
+  dependencies = [ hassette-client ];
+
+  # The test suite needs a running hassette instance next to
+  # pytest-homeassistant-custom-component.
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/NodeJSmith/hass-hassette/releases/tag/v${version}";
+    description = "Integration that exposes a hassette instance's apps and devices to Home Assistant";
+    homepage = "https://github.com/NodeJSmith/hass-hassette";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
