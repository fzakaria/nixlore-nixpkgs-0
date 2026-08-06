From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] home-assistant-custom-components.midea_ac: enable tests that now work
Date: Thu, 06 Aug 2026 14:54:05 +0000
Message-ID: <549900.patch.fb63b523527b@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/fb63b523527b39abff31aa2956a7c54aba9e4f0d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/midea_ac/package.nix            | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
index e72ccb9f856d..8c8cc1b008a1 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
@@ -26,17 +26,6 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # tests try to open sockets
-    "test_manual_flow_ac_device"
-    "test_manual_flow_cc_device"
-    # lingering datacoordinator timer on test teardown
-    "test_refresh_apply_race_condition"
-    "test_refresh_apply_race_condition_with_proxy"
-    "test_group5_entity_request_enable"
-    "test_energy_sensor_request_enable"
-  ];
-
   meta = {
     changelog = "https://github.com/mill1000/midea-ac-py/releases/tag/${src.tag}";
     description = "Home Assistant custom integration to control Midea (and associated brands) air conditioners via LAN";
