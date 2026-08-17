From: "rdk31" <git@rdk31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.homewhiz: init at 0.5.25
Date: Mon, 17 Aug 2026 19:01:36 +0000
Message-ID: <553686.patch.7c10810b3893@nixpkgs.nixlore.dev>
In-Reply-To: <553686@nixpkgs.nixlore.dev>
References: <553686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553686/commits/7c10810b389376cffa3fff8006bf3181aba977e8
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/homewhiz/package.nix    | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/homewhiz/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
new file mode 100644
index 000000000000..0aeebda6f21b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+
+  aiohttp,
+  awsiotsdk,
+  bleak,
+  bleak-retry-connector,
+  bidict,
+  dacite,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "home-assistant-HomeWhiz";
+  domain = "homewhiz";
+  version = "0.5.25";
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-HomeWhiz";
+    repo = "home-assistant-HomeWhiz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rqjP09J1YPH2gSwFvgZBGGjRMwzcpjx83iCqDepbDY8=";
+  };
+
+  dependencies = [
+    aiohttp
+    awsiotsdk
+    bidict
+    bleak
+    bleak-retry-connector
+    dacite
+  ];
+
+  meta = {
+    changelog = "https://github.com/home-assistant-HomeWhiz/home-assistant-HomeWhiz/releases/tag/${finalAttrs.src.tag}";
+    description = "Home Assistant custom component for devices that can connect to HomeWhiz mobile app (Beko, Grundig, Arcelik)";
+    homepage = "https://github.com/home-assistant-HomeWhiz/home-assistant-HomeWhiz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rdk31 ];
+  };
+})
