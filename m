From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] home-assistant-custom-components.moonraker: enable tests that now work, do not randomly disable phases
Date: Thu, 06 Aug 2026 14:54:00 +0000
Message-ID: <549900.patch.387d9f57a91f@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/387d9f57a91f9b62dd92d254203ddb8026d96b31
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/moonraker/package.nix              | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index a415ca09f4c1..adb8577500f6 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -34,15 +34,6 @@ buildHomeAssistantComponent rec {
   ]
   ++ home-assistant.getPackages "camera" home-assistant.python3Packages;
 
-  disabledTests = [
-    # tests try to open sockets
-    "test_thumbnail_camera_from_img_to_none"
-    "test_bad_connection_config_flow"
-  ];
-
-  #skip phases with nothing to do
-  dontConfigure = true;
-
   meta = {
     changelog = "https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/${version}";
     description = "Custom integration for Moonraker and Klipper in Home Assistant";
