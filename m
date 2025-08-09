From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zigbee2mqtt: Update homeassistant setting
Date: Sat, 09 Aug 2025 23:01:20 +0000
Message-ID: <432380.patch.1c6b721b62bc@nixpkgs.nixlore.dev>
In-Reply-To: <432380@nixpkgs.nixlore.dev>
References: <432380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432380/commits/1c6b721b62bc45f568e3f218aa0c1322e4d59739
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now no longer a top-level boolean:

* https://www.zigbee2mqtt.io/guide/configuration/homeassistant.html
* https://github.com/Koenkk/zigbee2mqtt.io/commit/ae8965a0589789449cd9478adced39a2fb69760c#diff-aa9667dbf49ded55b85667093efbf5f706f30496292182850e7f94bb2e1e0774
---
 nixos/modules/services/home-automation/zigbee2mqtt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/zigbee2mqtt.nix b/nixos/modules/services/home-automation/zigbee2mqtt.nix
index 678942950ca1..d02cc7484991 100644
--- a/nixos/modules/services/home-automation/zigbee2mqtt.nix
+++ b/nixos/modules/services/home-automation/zigbee2mqtt.nix
@@ -41,7 +41,7 @@ in
       default = { };
       example = lib.literalExpression ''
         {
-          homeassistant = config.services.home-assistant.enable;
+          homeassistant.enabled = config.services.home-assistant.enable;
           permit_join = true;
           serial = {
             port = "/dev/ttyACM1";
@@ -60,7 +60,7 @@ in
 
     # preset config values
     services.zigbee2mqtt.settings = {
-      homeassistant = lib.mkDefault config.services.home-assistant.enable;
+      homeassistant.enabled = lib.mkDefault config.services.home-assistant.enable;
       permit_join = lib.mkDefault false;
       mqtt = {
         base_topic = lib.mkDefault "zigbee2mqtt";
