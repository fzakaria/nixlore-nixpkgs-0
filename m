From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] home-assistant-custom-components.elegoo_printer: 2.12.2 -> 2.13.1
Date: Sun, 27 Sep 2026 16:36:36 +0000
Message-ID: <567554.patch.cbffad69d4d7@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/cbffad69d4d769f68eb003037f5fe7b44aeefaa0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v2.13.0
https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v2.13.1
---
 .../custom-components/elegoo_printer/package.nix      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
index c5b9a4ee0da8..4db2dffa1ad4 100644
--- a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
@@ -11,6 +11,7 @@
   websockets,
 
   # tests
+  pytest-asyncio,
   pytestCheckHook,
   aiohttp,
   home-assistant,
@@ -19,13 +20,13 @@
 buildHomeAssistantComponent rec {
   owner = "danielcherubini";
   domain = "elegoo_printer";
-  version = "2.12.2";
+  version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "danielcherubini";
     repo = "elegoo-homeassistant";
     tag = "v${version}";
-    hash = "sha256-iso1y8fjX88esIJPtgKQIOLlNYnj6zf9W/WlftQzewU=";
+    hash = "sha256-L3oFUCqxkygiwTTeHR9MMneA5q4+YFHBoNAxqbqp/Sk=";
   };
 
   dependencies = [
@@ -37,11 +38,17 @@ buildHomeAssistantComponent rec {
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
     aiohttp
     home-assistant
   ];
 
+  disabledTestPaths = [
+    # https://github.com/danielcherubini/elegoo-homeassistant/issues/419
+    "custom_components/elegoo_printer/tests/test_coordinator.py"
+  ];
+
   meta = {
     changelog = "https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v${version}";
     description = "Home Assistant integration for Elegoo 3D printers using the SDCP protocol";
