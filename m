From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] home-assistant-custom-components.opendisplay: 2.0.2 -> 3.0.2
Date: Sun, 27 Sep 2026 16:36:42 +0000
Message-ID: <567554.patch.0f35f41ec091@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/0f35f41ec09159adb8fcc1a00d22b5dac26e0766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenDisplay/Home_Assistant_Integration/blob/3.0.2/CHANGELOG.md
---
 .../custom-components/opendisplay/package.nix  | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
index ce0781ea8beb..353d7a03086a 100644
--- a/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opendisplay/package.nix
@@ -8,13 +8,19 @@
   bleak-retry-connector,
   python-resize-image,
   numpy,
+  odl-renderer,
   qrcode,
+  py-opendisplay,
   requests-toolbelt,
+  silabs-ble-ota,
   websocket-client,
   websockets,
 
   # tests
+  home-assistant,
   pytest-asyncio,
+  pytest-cov-stub,
+  pytest-freezegun,
   pytest-homeassistant-custom-component,
   pytestCheckHook,
 }:
@@ -22,22 +28,25 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "OpenDisplay";
   domain = "opendisplay";
-  version = "2.0.2";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "Home_Assistant_Integration";
     tag = finalAttrs.version;
-    hash = "sha256-EmcDY31cTWK+JRErM6EWO0jrQvIaxKXgeI6i5qiwYGU=";
+    hash = "sha256-m76Ie6yBs5evTZ4Myp+YvFzbWnAOBUREoy2R0cKlwuw=";
   };
 
   dependencies = [
     bleak
     bleak-retry-connector
     numpy
+    odl-renderer
     python-resize-image
     qrcode
+    py-opendisplay
     requests-toolbelt
+    silabs-ble-ota
     websocket-client
     websockets
   ]
@@ -50,9 +59,12 @@ buildHomeAssistantComponent (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
+    pytest-freezegun
     pytest-homeassistant-custom-component
     pytestCheckHook
-  ];
+  ]
+  ++ (home-assistant.getPackages "usb" home-assistant.python3Packages);
 
   disabledTestPaths = [
     # Probably mismatch in fontconfig priorities
