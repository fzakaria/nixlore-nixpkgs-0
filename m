From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.arpscan_tracker: init at 2.1.8
Date: Wed, 04 Nov 2026 00:10:15 +0000
Message-ID: <582911.patch.019290776a5b@nixpkgs.nixlore.dev>
In-Reply-To: <582911@nixpkgs.nixlore.dev>
References: <582911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582911/commits/019290776a5b4898733f30f0dd17dc5b9a17dbed
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../arpscan_tracker/package.nix               | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
new file mode 100644
index 000000000000..a56e4f9a4ac8
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  ouilookup,
+  scapy,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "cyberjunky";
+  domain = "arpscan_tracker";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "home-assistant-arpscan_tracker";
+    tag = version;
+    hash = "sha256-9WurVLLERUSo6guKJDWUQzkszvm9swmcqbYApdhgDFI=";
+  };
+
+  dependencies = [
+    ouilookup
+    scapy
+  ];
+
+  meta = {
+    changelog = "https://github.com/cyberjunky/home-assistant-arpscan_tracker/releases/tag/${version}";
+    description = "Device tracker that discovers network devices with ARP scans";
+    homepage = "https://github.com/cyberjunky/home-assistant-arpscan_tracker";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+}
