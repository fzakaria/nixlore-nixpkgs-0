From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hass_web_proxy: relax hass-web-proxy-lib constraint
Date: Thu, 07 May 2026 11:31:19 +0000
Message-ID: <517636.patch.d07ebbef6eda@nixpkgs.nixlore.dev>
In-Reply-To: <517636@nixpkgs.nixlore.dev>
References: <517636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517636/commits/d07ebbef6eda8b6899ffbec3f44d7ef401ea900d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/hass_web_proxy/package.nix              | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix b/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix
index 7859ce582bc6..f369ad5a2aa5 100644
--- a/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix
@@ -38,6 +38,10 @@ buildHomeAssistantComponent rec {
     urlmatch
   ];
 
+  ignoreVersionRequirement = [
+    "hass-web-proxy-lib"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-aiohttp
