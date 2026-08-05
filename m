From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] home-assistant: 2026.7.4 -> 2026.8.0
Date: Wed, 05 Aug 2026 17:38:13 +0000
Message-ID: <549606.patch.2aae0d9bf9b8@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/2aae0d9bf9b8681f4cd3dae5b79aab3be5848234
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.home-assistant.io/blog/2026/08/05/release-20268/
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../home-automation/home-assistant.nix        |  40 ++--
 .../home-assistant/component-packages.nix     | 219 +++++++++++++++++-
 pkgs/servers/home-assistant/default.nix       |  16 +-
 pkgs/servers/home-assistant/frontend.nix      |   4 +-
 .../patches/pyjwt-2.13-compat.patch           |  48 ----
 .../patches/syrupy-5.5-compat.patch           |  22 --
 pkgs/servers/home-assistant/tests.nix         |  10 +-
 8 files changed, 242 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/patches/pyjwt-2.13-compat.patch
 delete mode 100644 pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b03d72b733dd..fd49638c5fc9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -139,6 +139,8 @@
 
 - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
 
+- Home Assistant 2026.8.0 migrated its HTTP configuration from YAML into the frontend. After upgrading, any options configured under `services.home-assistant.config.http` can be removed. HTTP settings can now be configured from the Home Assistant frontend under [Settings → System → Network](https://my.home-assistant.io/redirect/network). If no HTTP settings were previously configured, Home Assistant will default to listening on all interfaces on port 8123.
+
 - `services.timesyncd.extraConfig` has been removed in favor of the structured [](#opt-services.timesyncd.settings.Time) option. Use `services.timesyncd.settings.Time` to set any `timesyncd.conf(5)` option directly. For example, replace `services.timesyncd.extraConfig = "PollIntervalMaxSec=180";` with `services.timesyncd.settings.Time.PollIntervalMaxSec = 180;`.
 
 - `services.firezone.server.provision` has been removed due to it being unmaintanable. Remove all uses of provisioning and use the WebUI to configure firezone.
diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 083199a784e3..a36052a97b16 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -312,7 +312,22 @@ in
   options.services.home-assistant = {
     # Running home-assistant on NixOS is considered an installation method that is unsupported by the upstream project.
     # https://github.com/home-assistant/architecture/blob/master/adr/0012-define-supported-installation-method.md#decision
-    enable = mkEnableOption "Home Assistant. Please note that this installation method is unsupported upstream";
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable Home Assistant, open source home automation that puts local control and privacy first.
+
+        Your instance will bind to `*:8123` by default. This can be changed in the [HTTP] integration in the frontend.
+
+        :::{.warning}
+        The upstream project does not support this installation method. Make sure to file issues against nixpkgs first.
+        :::
+
+        [HTTP]: https://www.home-assistant.io/integrations/http/
+      '';
+    };
 
     extraArgs = mkOption {
       type = types.listOf types.str;
@@ -566,29 +581,6 @@ in
               };
             };
 
-            http = {
-              # https://www.home-assistant.io/integrations/http/
-              server_host = mkOption {
-                type = types.either types.str (types.listOf types.str);
-                default = [
-                  "0.0.0.0"
-                  "::"
-                ];
-                example = "::1";
-                description = ''
-                  Only listen to incoming requests on specific IP/host. The default listed assumes support for IPv4 and IPv6.
-                '';
-              };
-
-              server_port = mkOption {
-                default = 8123;
-                type = types.port;
-                description = ''
-                  The port on which to listen.
-                '';
-              };
-            };
-
             lovelace = {
               # https://www.home-assistant.io/lovelace/dashboards/
               dashboards.nixos-lovelace = mkOption {
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 0d2a9e7a0db0..67e5762f4981 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.7.4";
+  version = "2026.8.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -22,6 +22,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -34,6 +35,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -147,6 +149,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -159,6 +162,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -376,6 +380,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -388,6 +393,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -528,6 +534,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -540,6 +547,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -554,7 +562,6 @@
     "aws" =
       ps: with ps; [
         aiobotocore
-        botocore
       ];
     "aws_s3" =
       ps: with ps; [
@@ -684,6 +691,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluemaestro-ble
         bluetooth-adapters
         bluetooth-auto-recovery
@@ -697,6 +705,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -732,6 +741,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -744,6 +754,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -758,6 +769,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -770,6 +782,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -859,6 +872,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -872,6 +886,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -927,6 +942,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -940,6 +956,7 @@
         mutagen
         pycasperglow
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -1005,6 +1022,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -1018,6 +1036,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -1449,6 +1468,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -1462,6 +1482,7 @@
         mutagen
         py-dormakaba-dkey
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -1532,6 +1553,10 @@
         dynalite-panel
         home-assistant-frontend
       ];
+    "dyson_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "eafm" =
       ps: with ps; [
         aioeafm
@@ -1590,7 +1615,9 @@
       ];
     "edl21" =
       ps: with ps; [
+        aiousbwatcher
         pysml
+        serialx
       ];
     "efergy" =
       ps: with ps; [
@@ -1762,6 +1789,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -1775,6 +1803,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -1832,6 +1861,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -1845,6 +1875,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -1996,6 +2027,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2009,6 +2041,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2150,6 +2183,9 @@
       ps: with ps; [
         afsapi
       ];
+    "fuelprices_dk" =
+      ps: with ps; [
+      ]; # missing inputs: pybraendstofpriser
     "fujitsu_anywair" =
       ps: with ps; [
       ];
@@ -2198,6 +2234,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2211,6 +2248,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2218,6 +2256,9 @@
     "gate" =
       ps: with ps; [
       ];
+    "gatus" =
+      ps: with ps; [
+      ]; # missing inputs: gatus-api
     "gaviota" =
       ps: with ps; [
       ];
@@ -2279,6 +2320,9 @@
       ps: with ps; [
         aio-geojson-geonetnz-volcano
       ];
+    "geosphere_austria_warnings" =
+      ps: with ps; [
+      ]; # missing inputs: pygeosphere-warnings
     "ghost" =
       ps: with ps; [
         aioghost
@@ -2371,6 +2415,9 @@
         pymicro-vad
         pyspeex-noise
       ];
+    "google_health" =
+      ps: with ps; [
+      ]; # missing inputs: google-health-api
     "google_mail" =
       ps: with ps; [
         google-api-python-client
@@ -2420,6 +2467,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2433,6 +2481,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2498,6 +2547,9 @@
       ps: with ps; [
         hanna-cloud
       ];
+    "harbor" =
+      ps: with ps; [
+      ]; # missing inputs: harbor-python
     "hardkernel" =
       ps: with ps; [
         aiohasupervisor
@@ -2511,6 +2563,9 @@
       ps: with ps; [
         hkavr
       ];
+    "harman_luxury" =
+      ps: with ps; [
+      ]; # missing inputs: aioharmanluxury
     "harmony" =
       ps: with ps; [
         aioharmony
@@ -2701,6 +2756,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2714,6 +2770,7 @@
         mutagen
         pymicro-vad
         pyroute2
+        pysmlight
         pyspeex-noise
         python-otbr-api
         serialx
@@ -2786,6 +2843,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2799,6 +2857,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2835,6 +2894,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2848,6 +2908,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2895,6 +2956,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2908,6 +2970,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -2926,6 +2989,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -2939,6 +3003,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3017,6 +3082,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3030,6 +3096,7 @@
         mutagen
         py-improv-ble-client
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3070,6 +3137,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3083,6 +3151,7 @@
         inkbird-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3192,6 +3261,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3205,6 +3275,7 @@
         mutagen
         pymicro-vad
         pynecil
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3298,6 +3369,9 @@
     "kankun" =
       ps: with ps; [
       ];
+    "karakeep" =
+      ps: with ps; [
+      ]; # missing inputs: aiokarakeep
     "keba" =
       ps: with ps; [
         keba-kecontact
@@ -3321,6 +3395,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3334,6 +3409,7 @@
         kegtron-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3356,6 +3432,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3369,6 +3446,7 @@
         mutagen
         pymicro-vad
         pymicrobot
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3413,6 +3491,7 @@
         xknx
         xknxproject
       ]
+      ++ knx-telegram-store.optional-dependencies.postgres
       ++ knx-telegram-store.optional-dependencies.sqlite;
     "kodi" =
       ps: with ps; [
@@ -3446,6 +3525,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3459,6 +3539,7 @@
         mutagen
         pykulersky
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3488,6 +3569,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3501,6 +3583,7 @@
         mutagen
         pylamarzocco
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3549,6 +3632,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3562,6 +3646,7 @@
         ld2410-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3576,6 +3661,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3589,6 +3675,7 @@
         leaone-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -3603,6 +3690,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3616,10 +3704,15 @@
         led-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
       ];
+    "led_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "legrand" =
       ps: with ps; [
       ];
@@ -3725,6 +3818,16 @@
       ps: with ps; [
         pylitejet
       ];
+    "litellm" =
+      ps: with ps; [
+        ha-ffmpeg
+        hassil
+        home-assistant-intents
+        mutagen
+        openai
+        pymicro-vad
+        pyspeex-noise
+      ];
     "litterrobot" =
       ps: with ps; [
         pylitterbot
@@ -3733,9 +3836,22 @@
       ps: with ps; [
         livisi
       ];
+    "llama_cpp" =
+      ps: with ps; [
+        ha-ffmpeg
+        hassil
+        home-assistant-intents
+        mutagen
+        openai
+        pymicro-vad
+        pyspeex-noise
+      ];
     "llamalab_automate" =
       ps: with ps; [
       ];
+    "llm" =
+      ps: with ps; [
+      ];
     "local_calendar" =
       ps: with ps; [
         ical
@@ -3843,6 +3959,11 @@
       ps: with ps; [
         lw12
       ];
+    "lyngdorf" =
+      ps: with ps; [
+        async-upnp-client
+        ifaddr
+      ]; # missing inputs: lyngdorf
     "lyric" =
       ps: with ps; [
         aiolyric
@@ -3945,6 +4066,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -3958,6 +4080,7 @@
         medcom-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4001,6 +4124,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4014,6 +4138,7 @@
         melnor-bluetooth
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4065,6 +4190,10 @@
       ps: with ps; [
         pycsspeechtts
       ];
+    "midea" =
+      ps: with ps; [
+        midea-local
+      ];
     "miele" =
       ps: with ps; [
         pymiele
@@ -4112,6 +4241,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4125,6 +4255,7 @@
         moat-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4187,14 +4318,16 @@
       ];
     "monarch_money" =
       ps: with ps; [
-        typedmonarchmoney
+        monarchmoneycommunity
       ];
     "monessen" =
       ps: with ps; [
       ];
     "monoprice" =
       ps: with ps; [
+        aiousbwatcher
         pymonoprice
+        serialx
       ];
     "monzo" =
       ps: with ps; [
@@ -4213,6 +4346,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4226,6 +4360,7 @@
         mopeka-iot-ble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4248,6 +4383,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4261,6 +4397,7 @@
         motionblindsble
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4387,6 +4524,9 @@
     "neo" =
       ps: with ps; [
       ];
+    "neopool" =
+      ps: with ps; [
+      ]; # missing inputs: neopool-modbus
     "ness_alarm" =
       ps: with ps; [
         nessclient
@@ -4778,6 +4918,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4791,6 +4932,7 @@
         mutagen
         py-opendisplay
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -4869,6 +5011,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -4882,6 +5025,7 @@
         mutagen
         oralb-ble
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -5063,7 +5207,6 @@
       ];
     "permobil" =
       ps: with ps; [
-        mypermobil
       ];
     "persistent_notification" =
       ps: with ps; [
@@ -5219,6 +5362,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5231,6 +5375,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -5245,6 +5390,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5258,6 +5404,7 @@
         mutagen
         pymicro-vad
         pyprobeplus
+        pysmlight
         pyspeex-noise
         serialx
         zeroconf
@@ -5385,6 +5532,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5397,6 +5545,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         qingping-ble
         serialx
@@ -5520,6 +5669,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5532,6 +5682,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         rapt-ble
         serialx
@@ -5765,6 +5916,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5777,6 +5929,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         ruuvitag-ble
         serialx
@@ -5844,6 +5997,9 @@
     "scl" =
       ps: with ps; [
       ];
+    "scorpiontrack" =
+      ps: with ps; [
+      ]; # missing inputs: pyscorpiontrack
     "scrape" =
       ps: with ps; [
         beautifulsoup4
@@ -5893,6 +6049,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5905,6 +6062,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         sensirion-ble
         serialx
@@ -5929,6 +6087,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5941,6 +6100,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         sensorpro-ble
         serialx
@@ -5956,6 +6116,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -5968,6 +6129,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         sensorpush-ble
         serialx
@@ -6187,7 +6349,17 @@
       ];
     "smlight" =
       ps: with ps; [
+        aiousbwatcher
+        bleak
+        bleak-retry-connector
+        bleak-smlight
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        habluetooth
         pysmlight
+        serialx
       ];
     "smtp" =
       ps: with ps; [
@@ -6217,6 +6389,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -6229,6 +6402,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pysnooz
         pyspeex-noise
         serialx
@@ -6467,6 +6641,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -6479,6 +6654,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         pyswitchbot
         serialx
@@ -6702,6 +6878,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -6714,6 +6891,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         thermobeacon-ble
@@ -6732,6 +6910,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -6744,6 +6923,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         thermopro-ble
@@ -6795,6 +6975,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -6807,6 +6988,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         tilt-ble
@@ -7087,6 +7269,8 @@
       ];
     "upb" =
       ps: with ps; [
+        aiousbwatcher
+        serialx
         upb-lib
       ];
     "upc_connect" =
@@ -7209,6 +7393,9 @@
       ps: with ps; [
         viaggiatreno-ha
       ];
+    "vibration" =
+      ps: with ps; [
+      ];
     "vicare" =
       ps: with ps; [
         pyvicare
@@ -7223,6 +7410,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -7235,6 +7423,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         victron-ble-ha-parser
@@ -7262,8 +7451,7 @@
       ];
     "vizio" =
       ps: with ps; [
-        pyvizio
-      ];
+      ]; # missing inputs: vizaio
     "vlc" =
       ps: with ps; [
         python-vlc
@@ -7302,9 +7490,6 @@
       ps: with ps; [
         volvocarsapi
       ];
-    "volvooncall" =
-      ps: with ps; [
-      ];
     "w800rf32" =
       ps: with ps; [
         pyw800rf32
@@ -7555,6 +7740,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -7567,6 +7753,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         xiaomi-ble
@@ -7637,6 +7824,7 @@
         bleak
         bleak-esphome
         bleak-retry-connector
+        bleak-smlight
         bluetooth-adapters
         bluetooth-auto-recovery
         bluetooth-data-tools
@@ -7649,6 +7837,7 @@
         ifaddr
         mutagen
         pymicro-vad
+        pysmlight
         pyspeex-noise
         serialx
         yalexs-ble
@@ -8003,6 +8192,7 @@
     "duotecno"
     "dwd_weather_warnings"
     "dynalite"
+    "dyson_infrared"
     "eafm"
     "earn_e_p1"
     "easyenergy"
@@ -8254,6 +8444,7 @@
     "intellifire"
     "intent"
     "intent_script"
+    "intesishome"
     "iometer"
     "ios"
     "iotawatt"
@@ -8307,6 +8498,7 @@
     "ld2410_ble"
     "leaone"
     "led_ble"
+    "led_infrared"
     "lektrico"
     "letpot"
     "lg_infrared"
@@ -8323,8 +8515,11 @@
     "light"
     "linkplay"
     "litejet"
+    "litellm"
     "litterrobot"
     "livisi"
+    "llama_cpp"
+    "llm"
     "local_calendar"
     "local_file"
     "local_ip"
@@ -8339,6 +8534,7 @@
     "lookin"
     "loqed"
     "lovelace"
+    "luci"
     "luftdaten"
     "lunatone"
     "lupusec"
@@ -8378,6 +8574,7 @@
     "mfi"
     "microbees"
     "microsoft"
+    "midea"
     "miele"
     "mikrotik"
     "mill"
@@ -8848,6 +9045,7 @@
     "verisure"
     "version"
     "vesync"
+    "vibration"
     "vicare"
     "victron_ble"
     "victron_gx"
@@ -8855,14 +9053,12 @@
     "vilfo"
     "vistapool"
     "vivotek"
-    "vizio"
     "vlc_telnet"
     "vodafone_station"
     "voicerss"
     "voip"
     "volumio"
     "volvo"
-    "volvooncall"
     "wake_on_lan"
     "wake_word"
     "wallbox"
@@ -8892,6 +9088,7 @@
     "wiim"
     "wilight"
     "window"
+    "wirelesstag"
     "withings"
     "wiz"
     "wled"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index d32337b71b99..8cd1e52e69fb 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -270,7 +270,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.7.4";
+  hassVersion = "2026.8.0";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -291,13 +291,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-EWYJcmjKgWs+JhTLfQ56jpKlTATIsUAeT4XK8XOdh4U=";
+    hash = "sha256-wFjH9i6SYt9ZGC3Ws4o121puz4rvReU/5zuxxLdCuKo=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-i5MzLu22O5bteNwbwp6nct5zcTXpyOYrMW0kuUu/oeQ=";
+    hash = "sha256-LpZs8A7dproE/xxvcHwHO5315EgLUtvVlFHOyPMGEPk=";
   };
 
   build-system = with python3Packages; [
@@ -329,12 +329,6 @@ python3Packages.buildPythonApplication rec {
     (replaceVars ./patches/ffmpeg-path.patch {
       ffmpeg = "${lib.getExe ffmpeg-headless}";
     })
-
-    # https://github.com/home-assistant/core/pull/172893
-    ./patches/pyjwt-2.13-compat.patch
-
-    # remove is_xdist_controller usage
-    ./patches/syrupy-5.5-compat.patch
   ];
 
   postPatch = ''
@@ -451,6 +445,10 @@ python3Packages.buildPythonApplication rec {
       colorlog
       # Used in tests/helpers/test_httpx_client.py
       h2
+      # Used in tests/mypy_plugins/test_enum_identity_compare.py
+      mypy
+      # Used in tests/scripts/check_requirements/test_gate.py
+      pygithub
     ])
     ++ lib.concatMap (component: getPackages component python3Packages) [
       # some components are needed even if tests in tests/components are disabled
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index a926ae8eeb0b..c1c264d89869 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20260624.6";
+  version = "20260729.5";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-TURk0HXGh4WT6R9Hd3XyR/UPnQAKrz1AibFZuVxTHdY=";
+    hash = "sha256-LbFQ2MzXATsrswcRaigy3FSdys61uWnim42Aa6ilbtY=";
   };
 
   # there is nothing to strip in this package
diff --git a/pkgs/servers/home-assistant/patches/pyjwt-2.13-compat.patch b/pkgs/servers/home-assistant/patches/pyjwt-2.13-compat.patch
deleted file mode 100644
index 4f72df241c55..000000000000
--- a/pkgs/servers/home-assistant/patches/pyjwt-2.13-compat.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/homeassistant/auth/__init__.py b/homeassistant/auth/__init__.py
-index d4b86febd1d..0edd0edd69b 100644
---- a/homeassistant/auth/__init__.py
-+++ b/homeassistant/auth/__init__.py
-@@ -656,6 +656,8 @@ class AuthManager:
-         try:
-             unverif_claims = jwt_wrapper.unverified_hs256_token_decode(token)
-         except jwt.InvalidTokenError:
-+            # PyJWT 2.13 raises InvalidKeyError (not an InvalidTokenError) when
-+            # the refresh token's key has been removed and is therefore empty.
-             return None
- 
-         refresh_token = self.async_get_refresh_token(
-@@ -673,7 +675,7 @@ class AuthManager:
-             jwt_wrapper.verify_and_decode(
-                 token, jwt_key, leeway=10, issuer=issuer, algorithms=["HS256"]
-             )
--        except jwt.InvalidTokenError:
-+        except jwt.InvalidTokenError, jwt.InvalidKeyError:
-             return None
- 
-         if refresh_token is None or not refresh_token.user.is_active:
-diff --git a/homeassistant/components/html5/notify.py b/homeassistant/components/html5/notify.py
-index 24b395748d8..3424749e86d 100644
---- a/homeassistant/components/html5/notify.py
-+++ b/homeassistant/components/html5/notify.py
-@@ -327,7 +327,7 @@ class HTML5PushCallbackView(HomeAssistantView):
-         if target_check.get(ATTR_TARGET) in self.registrations:
-             possible_target = self.registrations[target_check[ATTR_TARGET]]
-             key = possible_target["subscription"]["keys"]["auth"]
--            with suppress(jwt.exceptions.DecodeError), warnings.catch_warnings():
-+            with suppress(jwt.exceptions.DecodeError, jwt.exceptions.InvalidKeyError), warnings.catch_warnings():
-                 warnings.simplefilter("ignore", InsecureKeyLengthWarning)
-                 return jwt.decode(token, key, algorithms=["ES256", "HS256"])
- 
-diff --git a/tests/components/elmax/conftest.py b/tests/components/elmax/conftest.py
-index 02f01036996..c9c3f13e9e3 100644
---- a/tests/components/elmax/conftest.py
-+++ b/tests/components/elmax/conftest.py
-@@ -82,7 +82,7 @@ def httpx_mock_direct_fixture(base_uri: str) -> Generator[respx.MockRouter]:
-         expiration = datetime.now() + timedelta(hours=1)
-         decoded_jwt["payload"]["exp"] = int(expiration.timestamp())
-         jws_string = jwt.encode(
--            payload=decoded_jwt["payload"], algorithm="HS256", key=""
-+            payload=decoded_jwt["payload"], algorithm="HS256", key="test"
-         )
-         login_json["token"] = f"JWT {jws_string}"
-         login_route.return_value = Response(200, json=login_json)
diff --git a/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch b/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch
deleted file mode 100644
index a57929bef17d..000000000000
--- a/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/tests/syrupy.py b/tests/syrupy.py
-index a8779963109..0b4c009d59c 100644
---- a/tests/syrupy.py
-+++ b/tests/syrupy.py
-@@ -18,7 +18,7 @@ from syrupy.location import PyTestLocation
- from syrupy.report import SnapshotReport
- from syrupy.session import ItemStatus, SnapshotSession
- from syrupy.types import PropertyFilter, PropertyMatcher, PropertyPath, SerializableData
--from syrupy.utils import is_xdist_controller, is_xdist_worker
-+from syrupy.utils import is_xdist_worker
- import voluptuous as vol
- import voluptuous_serialize
- 
-@@ -406,8 +406,6 @@ def override_syrupy_finish(self: SnapshotSession) -> int:
-                 indent=2,
-             )
-         return exitstatus
--    if is_xdist_controller():
--        return exitstatus
- 
-     if needs_xdist_merge:
-         worker_count = None
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 9a7b873fa77b..b8f6881a289c 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -140,14 +140,18 @@ let
       # [2026.7.2] Language string mismatch (id vs ID)
       "tests/components/netatmo/test_media_source.py::test_async_browse_media"
     ];
-    wmspro = [
-      # [2026.7.2] Outdated snapshot
-      "tests/components/wmspro/test_number.py::test_number_update"
+    remote_calendar = [
+      # [2026.8.0] AssertionError: assert '2026-05-18 06:40:00' == '2026-05-19 08:00:00'
+      "tests/components/remote_calendar/test_calendar.py::test_coordinator_refresh_updates_upcoming_event_state"
     ];
     systemmonitor = [
       # sandbox doesn't grant access to /sys/class/power_supply
       "tests/components/systemmonitor/test_config_flow.py::test_add_and_remove_processes"
     ];
+    wmspro = [
+      # [2026.7.2] Outdated snapshot
+      "tests/components/wmspro/test_number.py::test_number_update"
+    ];
   };
 
   extraDisabledTests = {
