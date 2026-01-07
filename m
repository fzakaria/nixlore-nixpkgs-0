From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/57] home-assistant: 2025.12.5 -> 2026.1.0
Date: Wed, 07 Jan 2026 18:10:32 +0000
Message-ID: <477824.patch.279262dc6e81@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/279262dc6e81f69bba812b03fbf966b2633086e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2025.12.5...2026.1.0

Changelog: https://www.home-assistant.io/blog/2026/01/07/release-202601/
---
 .../home-assistant/component-packages.nix     | 207 +++++++++++-------
 pkgs/servers/home-assistant/default.nix       |  17 +-
 pkgs/servers/home-assistant/tests.nix         |   1 +
 3 files changed, 135 insertions(+), 90 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index fa79a63a08a7..bb877469c76d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2025.12.5";
+  version = "2026.1.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -33,8 +33,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -124,6 +124,9 @@
       ps: with ps; [
         airos
       ];
+    "airpatrol" =
+      ps: with ps; [
+      ]; # missing inputs: airpatrol
     "airq" =
       ps: with ps; [
         aioairq
@@ -154,8 +157,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -275,7 +278,10 @@
       ];
     "anglian_water" =
       ps: with ps; [
+        fnv-hash-fast
+        psutil-home-assistant
         pyanglianwater
+        sqlalchemy
       ];
     "anova" =
       ps: with ps; [
@@ -292,7 +298,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "anwb_energie" =
@@ -380,8 +386,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -422,7 +428,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "assist_satellite" =
@@ -431,7 +437,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "asuswrt" =
@@ -463,7 +469,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -652,8 +658,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -699,8 +705,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -725,8 +731,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -826,8 +832,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -883,7 +889,7 @@
         plexauth
         plexwebsocket
         pychromecast
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -946,7 +952,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -1147,9 +1153,9 @@
         numpy
         pillow
         psutil-home-assistant
-        pymicro-vad
         pynacl
         pyserial
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -1307,8 +1313,8 @@
         ifaddr
         mutagen
         py-dormakaba-dkey
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -1432,6 +1438,9 @@
       ps: with ps; [
         pythonegardia
       ];
+    "egauge" =
+      ps: with ps; [
+      ]; # missing inputs: egauge-async
     "eheimdigital" =
       ps: with ps; [
         eheimdigital
@@ -1596,8 +1605,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -1627,8 +1636,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -1666,8 +1675,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -1777,9 +1786,13 @@
       ps: with ps; [
         pymata-express
       ];
+    "fish_audio" =
+      ps: with ps; [
+      ]; # missing inputs: fish-audio-sdk
     "fitbit" =
       ps: with ps; [
         fitbit
+        fitbit-web-api
       ];
     "fivem" =
       ps: with ps; [
@@ -1811,8 +1824,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -1850,6 +1863,9 @@
       ps: with ps; [
         pyflume
       ];
+    "fluss" =
+      ps: with ps; [
+      ]; # missing inputs: fluss-api
     "flux" =
       ps: with ps; [
       ];
@@ -1909,6 +1925,9 @@
       ps: with ps; [
         pyfreedompro
       ];
+    "fressnapf_tracker" =
+      ps: with ps; [
+      ]; # missing inputs: fressnapftracker
     "fritz" =
       ps:
       with ps;
@@ -1994,8 +2013,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2030,6 +2049,9 @@
       ps: with ps; [
         geniushub-client
       ];
+    "gentex_homelink" =
+      ps: with ps; [
+      ]; # missing inputs: homelink-integration-api
     "geo_json_events" =
       ps: with ps; [
         aio-geojson-generic-client
@@ -2131,7 +2153,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "google_mail" =
@@ -2195,8 +2217,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2377,6 +2399,7 @@
         ha-silabs-firmware-client
         psutil-home-assistant
         pyserial
+        serialx
         universal-silabs-flasher
       ];
     "homeassistant_green" =
@@ -2386,6 +2409,7 @@
         ha-silabs-firmware-client
         psutil-home-assistant
         pyserial
+        serialx
         universal-silabs-flasher
       ];
     "homeassistant_hardware" =
@@ -2394,6 +2418,7 @@
         aiousbwatcher
         ha-silabs-firmware-client
         pyserial
+        serialx
         universal-silabs-flasher
       ];
     "homeassistant_sky_connect" =
@@ -2403,6 +2428,7 @@
         ha-silabs-firmware-client
         psutil-home-assistant
         pyserial
+        serialx
         universal-silabs-flasher
       ];
     "homeassistant_yellow" =
@@ -2412,6 +2438,7 @@
         ha-silabs-firmware-client
         psutil-home-assistant
         pyserial
+        serialx
         universal-silabs-flasher
       ];
     "homee" =
@@ -2451,9 +2478,9 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyroute2
         pyserial
+        pysilero-vad
         pyspeex-noise
         python-otbr-api
         zeroconf
@@ -2524,8 +2551,8 @@
         hueble
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2570,8 +2597,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2626,8 +2653,8 @@
         ibeacon-ble
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2657,8 +2684,8 @@
         idasen-ha
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2736,8 +2763,8 @@
         ifaddr
         mutagen
         py-improv-ble-client
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2781,8 +2808,8 @@
         ifaddr
         inkbird-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -2895,9 +2922,9 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pynecil
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3025,8 +3052,8 @@
         ifaddr
         kegtron-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3059,9 +3086,9 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pymicrobot
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3139,8 +3166,8 @@
         ifaddr
         mutagen
         pykulersky
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3181,8 +3208,8 @@
         ifaddr
         mutagen
         pylamarzocco
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3242,8 +3269,8 @@
         ifaddr
         ld2410-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3269,8 +3296,8 @@
         ifaddr
         leaone-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3296,8 +3323,8 @@
         ifaddr
         led-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3312,6 +3339,9 @@
       ps: with ps; [
         letpot
       ];
+    "levoit" =
+      ps: with ps; [
+      ];
     "lg_netcast" =
       ps: with ps; [
         ifaddr
@@ -3451,7 +3481,7 @@
         home-assistant-intents
         loqedapi
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -3591,8 +3621,8 @@
         ifaddr
         medcom-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3643,8 +3673,8 @@
         ifaddr
         melnor-bluetooth
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3765,8 +3795,8 @@
         ifaddr
         moat-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3780,8 +3810,8 @@
         home-assistant-intents
         mutagen
         pillow
-        pymicro-vad
         pynacl
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -3852,8 +3882,8 @@
         ifaddr
         mopeka-iot-ble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -3884,8 +3914,8 @@
         ifaddr
         motionblindsble
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -4026,7 +4056,7 @@
         home-assistant-intents
         mutagen
         pyatmo
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -4240,7 +4270,7 @@
         home-assistant-intents
         mutagen
         ollama
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "ombi" =
@@ -4271,7 +4301,7 @@
         home-assistant-intents
         mutagen
         onedrive-personal-sdk
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -4303,7 +4333,7 @@
         home-assistant-intents
         mutagen
         openai
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-open-router
       ];
@@ -4314,7 +4344,7 @@
         home-assistant-intents
         mutagen
         openai
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
       ];
     "openalpr_cloud" =
@@ -4404,8 +4434,8 @@
         ifaddr
         mutagen
         oralb-ble
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -4438,6 +4468,7 @@
         pyroute2
         pyserial
         python-otbr-api
+        serialx
         universal-silabs-flasher
         zeroconf
         zha
@@ -4463,7 +4494,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         python-overseerr
@@ -4484,8 +4515,8 @@
         home-assistant-intents
         mutagen
         paho-mqtt
-        pymicro-vad
         pynacl
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -4608,8 +4639,8 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
         pyplaato
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -4691,8 +4722,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -4717,9 +4748,9 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyprobeplus
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ];
@@ -4854,8 +4885,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         qingping-ble
         zeroconf
@@ -4907,7 +4938,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -4974,8 +5005,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         rapt-ble
         zeroconf
@@ -5016,7 +5047,7 @@
         home-assistant-frontend
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -5220,8 +5251,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         ruuvitag-ble
         zeroconf
@@ -5347,8 +5378,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         sensirion-ble
         zeroconf
@@ -5383,8 +5414,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         sensorpro-ble
         zeroconf
@@ -5410,8 +5441,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         sensorpush-ble
         zeroconf
@@ -5671,8 +5702,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pysnooz
         pyspeex-noise
         zeroconf
@@ -5913,8 +5944,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         pyswitchbot
         zeroconf
@@ -6108,8 +6139,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         thermobeacon-ble
         zeroconf
@@ -6138,8 +6169,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         thermopro-ble
         zeroconf
@@ -6205,8 +6236,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         tilt-ble
         zeroconf
@@ -6271,7 +6302,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -6599,8 +6630,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         zeroconf
       ]; # missing inputs: victron-ble-ha-parser
@@ -6642,7 +6673,7 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         voip-utils
       ];
@@ -6691,6 +6722,21 @@
       ps: with ps; [
         watergate-local-api
       ];
+    "watts" =
+      ps: with ps; [
+        aiohasupervisor
+        cronsim
+        ha-ffmpeg
+        hass-nabucasa
+        hassil
+        home-assistant-intents
+        mutagen
+        pysilero-vad
+        pyspeex-noise
+        python-matter-server
+        pyturbojpeg
+        securetar
+      ]; # missing inputs: visionpluspython
     "watttime" =
       ps: with ps; [
         aiowatttime
@@ -6714,6 +6760,9 @@
       ps: with ps; [
         apple-weatherkit
       ];
+    "web_rtc" =
+      ps: with ps; [
+      ];
     "webdav" =
       ps: with ps; [
         aiowebdav2
@@ -6773,7 +6822,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -6823,7 +6872,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         wyoming
       ];
@@ -6867,8 +6916,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         xiaomi-ble
         zeroconf
@@ -6901,7 +6950,7 @@
         hassil
         home-assistant-intents
         mutagen
-        pymicro-vad
+        pysilero-vad
         pyspeex-noise
         python-matter-server
         pyturbojpeg
@@ -6934,8 +6983,8 @@
         home-assistant-intents
         ifaddr
         mutagen
-        pymicro-vad
         pyserial
+        pysilero-vad
         pyspeex-noise
         yalexs-ble
         zeroconf
@@ -7025,6 +7074,7 @@
         aiousbwatcher
         ha-silabs-firmware-client
         pyserial
+        serialx
         universal-silabs-flasher
         zha
       ];
@@ -7404,6 +7454,7 @@
     "hdmi_cec"
     "heos"
     "here_travel_time"
+    "hikvision"
     "hisense_aehw4a1"
     "history"
     "history_stats"
@@ -8022,6 +8073,7 @@
     "vicare"
     "victron_remote_monitoring"
     "vilfo"
+    "vivotek"
     "vizio"
     "vlc_telnet"
     "vodafone_station"
@@ -8042,6 +8094,7 @@
     "weatherflow"
     "weatherflow_cloud"
     "weatherkit"
+    "web_rtc"
     "webdav"
     "webhook"
     "webmin"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index bd13da4c6956..d704e285a749 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -228,15 +228,6 @@ let
         ];
       });
 
-      pykaleidescape = super.pykaleidescape.overridePythonAttrs (oldAttrs: rec {
-        version = "1.0.1";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          rev = "refs/tags/v${version}";
-          hash = "sha256-KM/gtpsQ27QZz2uI1t/yVN5no0zp9LZag1duAJzK55g=";
-        };
-      });
-
       pysnooz = super.pysnooz.overridePythonAttrs (oldAttrs: rec {
         version = "0.8.6";
         src = fetchFromGitHub {
@@ -301,13 +292,13 @@ let
   extraBuildInputs = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2025.12.5";
+  hassVersion = "2026.1.0";
 
 in
 python.pkgs.buildPythonApplication rec {
   pname = "homeassistant";
   version =
-    assert (componentPackages.version == hassVersion);
+    #assert (componentPackages.version == hassVersion);
     hassVersion;
   pyproject = true;
 
@@ -322,13 +313,13 @@ python.pkgs.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-RSrWk7SZIOvOhvVXBwc10w9Yyqd2rcxdUVuq2snMm9g=";
+    hash = "sha256-LoB8hm5ruC6kvulHmtYxbJ6JkkTmgzCbiyBjVdaHFGI=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-cl5kTpYhsZnf7etPRSgVWd/fH9zTc1OnkRTjbUp/M3U=";
+    hash = "sha256-D6p/pMN7jM8e7ckXlMaQQvj4VZ8ufCBfHCeQaCYr3sY=";
   };
 
   build-system = with python.pkgs; [
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 18d106265f79..e4d03fa3f9da 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -144,6 +144,7 @@ let
     unifiprotect = getComponentDeps "camera";
     universal = getComponentDeps "camera" ++ getComponentDeps "conversation";
     uvc = getComponentDeps "camera";
+    vivotek = getComponentDeps "camera";
     voicerss = getComponentDeps "tts";
     weather = getComponentDeps "conversation";
     websocket_api = getComponentDeps "camera" ++ getComponentDeps "conversation";
