From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.keymaster: init at 0.6.1
Date: Mon, 21 Sep 2026 15:02:20 +0000
Message-ID: <565574.patch.d47e28b5af80@nixpkgs.nixlore.dev>
In-Reply-To: <565574@nixpkgs.nixlore.dev>
References: <565574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565574/commits/d47e28b5af80ecf67e31124ab919d9f383fa5ce9
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed changelog URL
---
 .../custom-components/keymaster/package.nix   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/keymaster/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/keymaster/package.nix b/pkgs/servers/home-assistant/custom-components/keymaster/package.nix
new file mode 100644
index 000000000000..389b40f13b7c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/keymaster/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "FutureTense";
+  domain = "keymaster";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "FutureTense";
+    repo = "keymaster";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3jjEfIWVFgGEsD5URDvT3l8Do0dn9VDcer62nIIyiHM=";
+  };
+
+  meta = {
+    changelog = "https://github.com/FutureTense/keymaster/releases/tag/v${finalAttrs.version}";
+    description = "Home Assistant integration for managing access codes on smart locks";
+    homepage = "https://github.com/FutureTense/keymaster";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frantathefranta ];
+  };
+})
