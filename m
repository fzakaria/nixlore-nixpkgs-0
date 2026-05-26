From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.custom-components.smarthq: init at 1.1.0
Date: Tue, 26 May 2026 04:21:40 +0000
Message-ID: <524307.patch.38d20638bc55@nixpkgs.nixlore.dev>
In-Reply-To: <524307@nixpkgs.nixlore.dev>
References: <524307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524307/commits/38d20638bc55e644ef87368d2ceb0cdc1c274dc2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot (Claude Opus 4.7)
---
 .../custom-components/smarthq/package.nix     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/smarthq/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/smarthq/package.nix b/pkgs/servers/home-assistant/custom-components/smarthq/package.nix
new file mode 100644
index 000000000000..301fa4e15907
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/smarthq/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  aiohttp,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "geappliances";
+  domain = "smarthq";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "geappliances";
+    repo = "geappliances-smarthq-integration";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LTLlkl4Mh0nSZfNVyLEItVPnQkM1nnDkPjsM98otp3w=";
+  };
+
+  dependencies = [
+    aiohttp
+  ];
+
+  meta = {
+    changelog = "https://github.com/geappliances/geappliances-smarthq-integration/releases/tag/${finalAttrs.src.tag}";
+    description = "Home Assistant integration for GE Appliances SmartHQ connected devices";
+    homepage = "https://github.com/geappliances/geappliances-smarthq-integration";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
