From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant-custom-components.hassette: init at 0.9.0
Date: Wed, 04 Nov 2026 00:25:44 +0000
Message-ID: <582923.patch.e0ea630df4af@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/e0ea630df4afc42a548790a7a47fea9ba208c414
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs the upstream suite (270 tests, 99.5% coverage) against the in-tree
`pytest-homeassistant`.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/hassette/package.nix    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hassette/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
new file mode 100644
index 000000000000..9b3de0f7251a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  home-assistant,
+  hassette-client,
+  pytest-cov,
+  pytest-freezer,
+  pytest-homeassistant,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "NodeJSmith";
+  domain = "hassette";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "hass-hassette";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CEXHtlR1YPv7XBBX5R65TPXLT4EbM7hHNrSJQ3VtWqI=";
+  };
+
+  dependencies = [ hassette-client ];
+
+  # The manifest pins the client release the integration was built against, but
+  # the server and this integration release independently.
+  ignoreVersionRequirement = [ "hassette-client" ];
+
+  # Upstream's addopts carry a `--cov-fail-under=95` gate, so pytest-cov is
+  # needed as a check input. The repo-tooling tests want a git checkout.
+  nativeCheckInputs = [
+    home-assistant
+    pytest-cov
+    pytest-freezer
+    pytest-homeassistant
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [ "tests/tools" ];
+
+  meta = {
+    changelog = "https://github.com/NodeJSmith/hass-hassette/releases/tag/${finalAttrs.src.tag}";
+    description = "Integration that exposes a hassette instance's apps and devices to Home Assistant";
+    homepage = "https://github.com/NodeJSmith/hass-hassette";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
