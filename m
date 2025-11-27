From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] home-assistant: 2025.11.3 -> 2025.12.0
Date: Thu, 27 Nov 2025 00:22:08 +0000
Message-ID: <465435.patch.f14cba6d6e87@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/f14cba6d6e87154d9a776ae7564d1b21a20e1613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2025.11.3...2025.12.0

Changelog: https://www.home-assistant.io/blog/2025/12/03/release-202512/
---
 .../home-assistant/component-packages.nix     | 192 ++++++++++--------
 pkgs/servers/home-assistant/default.nix       |  16 +-
 pkgs/servers/home-assistant/tests.nix         |  12 +-
 3 files changed, 123 insertions(+), 97 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 3dd771bb4a66..db61884534f9 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2025.11.3";
+  version = "2025.12.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -116,6 +116,10 @@
       ps: with ps; [
         pyairnow
       ];
+    "airobot" =
+      ps: with ps; [
+        pyairobotrest
+      ];
     "airos" =
       ps: with ps; [
         airos
@@ -269,6 +273,10 @@
       ps: with ps; [
         anel-pwrctrl-homeassistant
       ];
+    "anglian_water" =
+      ps: with ps; [
+        pyanglianwater
+      ];
     "anova" =
       ps: with ps; [
         anova-wifi
@@ -539,6 +547,10 @@
       ps: with ps; [
         azure-storage-blob
       ];
+    "backblaze_b2" =
+      ps: with ps; [
+        b2sdk
+      ];
     "backup" =
       ps: with ps; [
         aiohasupervisor
@@ -718,11 +730,6 @@
         pyspeex-noise
         zeroconf
       ];
-    "bluetooth_tracker" =
-      ps: with ps; [
-        bt-proximity
-        pybluez
-      ];
     "bmw_connected_drive" =
       ps:
       with ps;
@@ -844,6 +851,7 @@
       ps: with ps; [
         caldav
         icalendar
+        vobject
       ];
     "calendar" =
       ps: with ps; [
@@ -1026,6 +1034,9 @@
       ps: with ps; [
         pycoolmasternet-async
       ];
+    "cosori" =
+      ps: with ps; [
+      ];
     "counter" =
       ps: with ps; [
       ];
@@ -1054,10 +1065,6 @@
         crownstone-uart
         pyserial
       ];
-    "cups" =
-      ps: with ps; [
-        pycups
-      ];
     "currencylayer" =
       ps: with ps; [
       ];
@@ -1103,10 +1110,6 @@
       ps: with ps; [
         pydeconz
       ];
-    "decora" =
-      ps: with ps; [
-        bluepy
-      ]; # missing inputs: decora
     "decora_wifi" =
       ps: with ps; [
         decora-wifi
@@ -1251,14 +1254,6 @@
       ps: with ps; [
         pydiscovergy
       ];
-    "dlib_face_detect" =
-      ps: with ps; [
-        face-recognition
-      ];
-    "dlib_face_identify" =
-      ps: with ps; [
-        face-recognition
-      ];
     "dlink" =
       ps: with ps; [
         pyw215
@@ -1278,10 +1273,6 @@
       ps: with ps; [
         aiodns
       ];
-    "dominos" =
-      ps: with ps; [
-        pizzapi
-      ];
     "doods" =
       ps: with ps; [
         pillow
@@ -1425,13 +1416,6 @@
       ps: with ps; [
         aioecowitt
       ];
-    "eddystone_temperature" =
-      ps:
-      with ps;
-      [
-        beacontools
-      ]
-      ++ beacontools.optional-dependencies.scan;
     "edimax" =
       ps: with ps; [
         pyedimax
@@ -1542,6 +1526,10 @@
         psutil-home-assistant
         sqlalchemy
       ];
+    "energyid" =
+      ps: with ps; [
+        energyid-webhooks
+      ];
     "energyzero" =
       ps: with ps; [
         energyzero
@@ -1644,6 +1632,10 @@
         pyspeex-noise
         zeroconf
       ];
+    "essent" =
+      ps: with ps; [
+        essent-dynamic-pricing
+      ];
     "etherscan" =
       ps: with ps; [
         python-etherscan-api
@@ -1843,10 +1835,6 @@
       ps: with ps; [
         pyflic
       ];
-    "flick_electric" =
-      ps: with ps; [
-        pyflick
-      ];
     "flipr" =
       ps: with ps; [
         flipr-api
@@ -2111,6 +2099,9 @@
         ical
         oauth2client
       ];
+    "google_air_quality" =
+      ps: with ps; [
+      ]; # missing inputs: google_air_quality_api
     "google_assistant" =
       ps: with ps; [
         aiohasupervisor
@@ -2175,6 +2166,9 @@
       ps: with ps; [
         google-maps-routing
       ];
+    "google_weather" =
+      ps: with ps; [
+      ]; # missing inputs: python-google-weather-api
     "google_wifi" =
       ps: with ps; [
       ];
@@ -2240,9 +2234,6 @@
       ps: with ps; [
         growattserver
       ];
-    "gstreamer" =
-      ps: with ps; [
-      ]; # missing inputs: gstreamer-player
     "gtfs" =
       ps: with ps; [
         pygtfs
@@ -2255,6 +2246,9 @@
       ps: with ps; [
         habiticalib
       ];
+    "hanna" =
+      ps: with ps; [
+      ]; # missing inputs: hanna-cloud
     "hardkernel" =
       ps: with ps; [
         aiohasupervisor
@@ -2501,13 +2495,39 @@
     "huawei_lte" =
       ps: with ps; [
         huawei-lte-api
-        stringcase
         url-normalize
       ];
     "hue" =
       ps: with ps; [
         aiohue
       ];
+    "hue_ble" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        hueble
+        ifaddr
+        mutagen
+        pymicro-vad
+        pyserial
+        pyspeex-noise
+        zeroconf
+      ];
     "huisbaasje" =
       ps: with ps; [
         energyflip-client
@@ -3012,9 +3032,6 @@
     "kentuckypower" =
       ps: with ps; [
       ];
-    "keyboard" =
-      ps: with ps; [
-      ]; # missing inputs: pyuserinput
     "keyboard_remote" =
       ps: with ps; [
         asyncinotify
@@ -3130,6 +3147,9 @@
       ps: with ps; [
         pykwb
       ];
+    "labs" =
+      ps: with ps; [
+      ];
     "lacrosse" =
       ps: with ps; [
         pylacrosse
@@ -3360,9 +3380,6 @@
     "linx" =
       ps: with ps; [
       ];
-    "lirc" =
-      ps: with ps; [
-      ]; # missing inputs: python-lirc
     "litejet" =
       ps: with ps; [
         pylitejet
@@ -3512,6 +3529,7 @@
       ];
     "matrix" =
       ps: with ps; [
+        aiofiles
         matrix-nio
         pillow
       ];
@@ -4487,10 +4505,6 @@
       ps: with ps; [
         panasonic-viera
       ];
-    "pandora" =
-      ps: with ps; [
-        pexpect
-      ];
     "panel_custom" =
       ps: with ps; [
         home-assistant-frontend
@@ -5148,9 +5162,6 @@
       ps: with ps; [
         rova
       ];
-    "rpi_camera" =
-      ps: with ps; [
-      ];
     "rpi_power" =
       ps: with ps; [
         rpi-bad-power
@@ -5250,6 +5261,9 @@
       ps: with ps; [
         satel-integra
       ];
+    "saunum" =
+      ps: with ps; [
+      ]; # missing inputs: pysaunum
     "scene" =
       ps: with ps; [
       ];
@@ -5546,6 +5560,7 @@
       ];
     "slack" =
       ps: with ps; [
+        aiofiles
         slack-sdk
       ];
     "sleep_as_android" =
@@ -5615,10 +5630,6 @@
       ps: with ps; [
         pysmlight
       ];
-    "sms" =
-      ps: with ps; [
-        python-gammu
-      ];
     "smtp" =
       ps: with ps; [
       ];
@@ -5629,11 +5640,6 @@
       ps: with ps; [
         snapcast
       ];
-    "snips" =
-      ps: with ps; [
-        aiohasupervisor
-        paho-mqtt
-      ];
     "snmp" =
       ps: with ps; [
         pysnmp
@@ -5676,7 +5682,6 @@
         psutil-home-assistant
         solaredge-web
         sqlalchemy
-        stringcase
       ];
     "solaredge_local" =
       ps: with ps; [
@@ -5712,6 +5717,7 @@
     "sonos" =
       ps: with ps; [
         async-upnp-client
+        defusedxml
         ifaddr
         plexapi
         plexauth
@@ -6055,13 +6061,6 @@
     "template" =
       ps: with ps; [
       ];
-    "tensorflow" =
-      ps: with ps; [
-        numpy
-        pillow
-        pycocotools
-        tensorflow
-      ]; # missing inputs: tf-models-official
     "tesla_fleet" =
       ps: with ps; [
         tesla-fleet-api
@@ -6317,7 +6316,6 @@
     "traccar" =
       ps: with ps; [
         pytraccar
-        stringcase
       ];
     "traccar_server" =
       ps: with ps; [
@@ -6516,6 +6514,9 @@
     "vacuum" =
       ps: with ps; [
       ];
+    "vagner_pool" =
+      ps: with ps; [
+      ];
     "vallox" =
       ps: with ps; [
         vallox-websocket-api
@@ -6575,6 +6576,32 @@
       ps: with ps; [
         pyvicare
       ];
+    "victron_ble" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        ifaddr
+        mutagen
+        pymicro-vad
+        pyserial
+        pyspeex-noise
+        zeroconf
+      ]; # missing inputs: victron-ble-ha-parser
     "victron_remote_monitoring" =
       ps: with ps; [
         victron-vrm
@@ -6803,7 +6830,7 @@
       ];
     "xbox" =
       ps: with ps; [
-        xbox-webapi
+        python-xbox
       ];
     "xeoma" =
       ps: with ps; [
@@ -6880,9 +6907,6 @@
         yalexs
         yalexs-ble
       ];
-    "yale_home" =
-      ps: with ps; [
-      ];
     "yale_smart_alarm" =
       ps: with ps; [
         yalesmartalarmclient
@@ -7060,6 +7084,7 @@
     "airgradient"
     "airly"
     "airnow"
+    "airobot"
     "airos"
     "airq"
     "airthings"
@@ -7085,6 +7110,7 @@
     "android_ip_webcam"
     "androidtv"
     "androidtv_remote"
+    "anglian_water"
     "anova"
     "anthemav"
     "anthropic"
@@ -7122,6 +7148,7 @@
     "azure_devops"
     "azure_event_hub"
     "azure_storage"
+    "backblaze_b2"
     "backup"
     "baf"
     "balboa"
@@ -7174,6 +7201,7 @@
     "command_line"
     "compensation"
     "compit"
+    "concord232"
     "config"
     "configurator"
     "control4"
@@ -7184,7 +7212,6 @@
     "cover"
     "cpuspeed"
     "crownstone"
-    "cups"
     "cync"
     "daikin"
     "datadog"
@@ -7211,8 +7238,6 @@
     "directv"
     "discord"
     "discovergy"
-    "dlib_face_detect"
-    "dlib_face_identify"
     "dlink"
     "dlna_dmr"
     "dlna_dms"
@@ -7238,7 +7263,6 @@
     "econet"
     "ecovacs"
     "ecowitt"
-    "eddystone_temperature"
     "edl21"
     "efergy"
     "eheimdigital"
@@ -7259,6 +7283,7 @@
     "emulated_roku"
     "energenie_power_sockets"
     "energy"
+    "energyid"
     "energyzero"
     "enigma2"
     "enocean"
@@ -7270,6 +7295,7 @@
     "eq3btsmart"
     "escea"
     "esphome"
+    "essent"
     "eufylife_ble"
     "event"
     "everlights"
@@ -7298,7 +7324,6 @@
     "fjaraskupan"
     "flexit_bacnet"
     "flic"
-    "flick_electric"
     "flipr"
     "flo"
     "flume"
@@ -7403,6 +7428,7 @@
     "http"
     "huawei_lte"
     "hue"
+    "hue_ble"
     "huisbaasje"
     "humidifier"
     "hunterdouglas_powerview"
@@ -7480,6 +7506,7 @@
     "kostal_plenticore"
     "kraken"
     "kulersky"
+    "labs"
     "lacrosse_view"
     "lamarzocco"
     "lametric"
@@ -7682,7 +7709,6 @@
     "p1_monitor"
     "palazzetti"
     "panasonic_viera"
-    "pandora"
     "panel_custom"
     "paperless_ngx"
     "peblar"
@@ -7842,10 +7868,8 @@
     "smarty"
     "smhi"
     "smlight"
-    "sms"
     "smtp"
     "snapcast"
-    "snips"
     "snmp"
     "snoo"
     "snooz"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ebfc5e9c7d2a..b23df39ca731 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -87,8 +87,6 @@ let
         ];
       });
 
-      av = self.av_13;
-
       imageio = super.imageio.overridePythonAttrs (oldAttrs: {
         disabledTests = oldAttrs.disabledTests or [ ] ++ [
           # broken by pyav pin
@@ -293,7 +291,7 @@ let
   extraBuildInputs = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2025.11.3";
+  hassVersion = "2025.12.0";
 
 in
 python.pkgs.buildPythonApplication rec {
@@ -314,13 +312,13 @@ python.pkgs.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-Wd+q2ooNguJMKnQ1uzLJtglAyBFXjBSj5hjEgY4bgzY=";
+    hash = "sha256-yQrgNiqEvQDf1FQrx4Yy6P074JwGF7noK+FR4pyp/1g=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-KxpjOPlusEHT+bRtgs/9EsIksTd4pRMKsXb7e5q+b2Q=";
+    hash = "sha256-/xwUWNvG8YZN6NQFkURFt7NcU2+8zlrGHdcvmofoofQ=";
   };
 
   build-system = with python.pkgs; [
@@ -348,9 +346,11 @@ python.pkgs.buildPythonApplication rec {
     })
 
     (fetchpatch {
-      # [2025.11.2] fix matter snapshots
-      url = "https://github.com/home-assistant/core/commit/04458e01be0748c3f6c980e126d5238d1ca915b6.patch";
-      hash = "sha256-gzc0KmSZhOfHVRhIVmOTFTJMI+pAX+8LcOit4JUypyA=";
+      # pytest 9 renames some snapshots
+      name = "revert-to-pytest-8.patch";
+      url = "https://github.com/home-assistant/core/commit/3f22dbaa2e1a7776185ec443bf26f90e90e55efa.patch";
+      revert = true;
+      hash = "sha256-rHXpmHUNCr+lhYqiOVrCSQTWvWJ+jHNwPJzUeFtDPIw=";
     })
   ];
 
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 0ba85f3d459b..179240bf4f78 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -13,6 +13,7 @@ let
     air_quality = getComponentDeps "camera" ++ getComponentDeps "conversation";
     alexa = getComponentDeps "cloud" ++ getComponentDeps "frontend" ++ getComponentDeps "stream";
     android_ip_webcam = getComponentDeps "camera";
+    anthropic = getComponentDeps "ai_task";
     assist_pipeline = getComponentDeps "frontend";
     automation = getComponentDeps "frontend" ++ getComponentDeps "mobile_app";
     axis = getComponentDeps "camera" ++ getComponentDeps "deconz";
@@ -84,6 +85,7 @@ let
     microsoft = getComponentDeps "tts";
     microsoft_face_detect = getComponentDeps "conversation";
     microsoft_face_identify = getComponentDeps "conversation";
+    miele = getComponentDeps "cloud";
     mjpeg = getComponentDeps "camera";
     mobile_app = getComponentDeps "frontend";
     motioneye = getComponentDeps "camera";
@@ -148,6 +150,7 @@ let
       arrow
     ];
     yandextts = getComponentDeps "tts";
+    yolink = getComponentDeps "cloud";
     zeroconf = getComponentDeps "shelly";
     zha = getComponentDeps "deconz" ++ getComponentDeps "frontend";
     zwave_js = getComponentDeps "frontend";
@@ -178,15 +181,14 @@ let
       "tests/components/nzbget/test_config_flow.py::test_user_form_cannot_connect"
       "tests/components/nzbget/test_init.py::test_async_setup_raises_entry_not_ready"
     ];
-    openai_conversation = [
-      # Pydantic validation error
-      "tests/components/openai_conversation/test_conversation.py"
-      "tests/components/openai_conversation/test_ai_task.py"
-    ];
     overseerr = [
       # imports broken future module
       "tests/components/overseerr/test_event.py"
     ];
+    systemmonitor = [
+      # sandbox doesn't grant access to /sys/class/power_supply
+      "tests/components/systemmonitor/test_config_flow.py::test_add_and_remove_processes"
+    ];
     youtube = [
       # outdated snapshot
       "tests/components/youtube/test_sensor.py::test_sensor"
