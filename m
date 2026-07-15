From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.eero: init at 1.8.1
Date: Wed, 15 Jul 2026 21:10:09 +0000
Message-ID: <542367.patch.844d254b632e@nixpkgs.nixlore.dev>
In-Reply-To: <542367@nixpkgs.nixlore.dev>
References: <542367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542367/commits/844d254b632e1c9c1582b68807696c8d07c08377
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/eero/package.nix        | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/eero/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/eero/package.nix b/pkgs/servers/home-assistant/custom-components/eero/package.nix
new file mode 100644
index 000000000000..e5fd06afac1e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/eero/package.nix
@@ -0,0 +1,44 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pypng,
+  pyqrcode,
+}:
+
+buildHomeAssistantComponent rec {
+  version = "1.8.1";
+  owner = "schmittx";
+  domain = "eero";
+
+  src = fetchFromGitHub {
+    owner = "schmittx";
+    repo = "home-assistant-eero";
+    tag = version;
+    hash = "sha256-iAY5ZlJaSZedykIOiRxULbrs+b8iK0pGed3fHbF3b8E=";
+  };
+
+  # no tests
+  doCheck = false;
+
+  ignoreVersionRequirement = [
+    "pypng"
+    "pyqrcode"
+  ];
+
+  dependencies = [
+    pypng
+    pyqrcode
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Custom component to allow control of Eero networks in Home Assistant";
+    homepage = "https://github.com/schmittx/home-assistant-eero";
+    changelog = "https://github.com/schmittx/home-assistant-eero/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RoGreat ];
+  };
+}
