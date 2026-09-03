From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.planta: init at 1.3.1
Date: Thu, 03 Sep 2026 07:02:53 +0000
Message-ID: <559409.patch.0d2830ac538f@nixpkgs.nixlore.dev>
In-Reply-To: <559409@nixpkgs.nixlore.dev>
References: <559409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559409/commits/0d2830ac538f3758b8aaa4732285a88dcfc2355e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/planta/package.nix      | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/planta/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
new file mode 100644
index 000000000000..af54edc2b9ba
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  stringcase,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "natekspencer";
+  domain = "planta";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "ha-planta";
+    tag = finalAttrs.version;
+    hash = "sha256-LqRBWeman+ZwkIwfSWGuAW2aCwgmLXIME0U6uz+IDVE=";
+  };
+
+  postPatch = ''
+    substituteInPlace custom_components/planta/manifest.json \
+      --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
+  '';
+
+  dependencies = [ stringcase ];
+
+  meta = {
+    description = "Home Assistant integration for the Planta plant care app";
+    homepage = "https://github.com/natekspencer/ha-planta";
+    changelog = "https://github.com/natekspencer/ha-planta/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
