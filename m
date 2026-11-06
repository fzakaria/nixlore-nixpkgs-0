From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] home-assistant: 2026.10.4 -> 2026.11.0
Date: Fri, 06 Nov 2026 01:24:58 +0000
Message-ID: <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/7f7fa763267c73b2c5848ec1c270b5b39dfaf4fb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/component-packages.nix     | 449 ++++++++++++++++--
 pkgs/servers/home-assistant/default.nix       |  60 ++-
 pkgs/servers/home-assistant/frontend.nix      |   4 +-
 .../patches/skip-environment-check.patch      |  18 +
 .../patches/verify-event-loop-thread.patch    |  23 +
 .../python-modules/hassfest/default.nix       |  33 ++
 .../pytest-homeassistant/default.nix          |  90 ++++
 pkgs/servers/home-assistant/tests.nix         |  22 +-
 .../update-component-packages.py              |   3 +-
 pkgs/servers/home-assistant/update.py         |  12 +-
 10 files changed, 642 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/patches/skip-environment-check.patch
 create mode 100644 pkgs/servers/home-assistant/patches/verify-event-loop-thread.patch
 create mode 100644 pkgs/servers/home-assistant/python-modules/hassfest/default.nix
 create mode 100644 pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 13a9960f729a..f2c89b9afb33 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.10.4";
+  version = "2026.11.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -11,6 +11,34 @@
       ps: with ps; [
         jaraco-abode
       ];
+    "abrp" =
+      ps: with ps; [
+        aiohasupervisor
+        aiousbwatcher
+        bleak
+        bleak-retry-connector
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        cronsim
+        dbus-fast
+        gazetteer-matcher
+        ha-ffmpeg
+        habluetooth
+        hass-nabucasa
+        hassil
+        home-assistant-intents
+        ifaddr
+        matter-ble-proxy
+        matter-python-client
+        mutagen
+        openai
+        pymicro-vad
+        pyspeex-noise
+        pyturbojpeg
+        securetar
+        serialx
+      ]; # missing inputs: aioabrp
     "acaia" =
       ps: with ps; [
         aioacaia
@@ -86,6 +114,19 @@
     "aep_texas" =
       ps: with ps; [
       ];
+    "aerosmart" =
+      ps:
+      with ps;
+      [
+        aiohasupervisor
+        aiousbwatcher
+        ifaddr
+        modbus-connection
+        pymodbus
+        serialx
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus; # missing inputs: aerosmart-modbus
     "aftership" =
       ps: with ps; [
         pyaftership
@@ -216,6 +257,10 @@
       ps: with ps; [
         aioamazondevices
       ];
+    "alpha_bidet_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "alpha_vantage" =
       ps: with ps; [
         alpha-vantage
@@ -252,6 +297,7 @@
       ps: with ps; [
         aiohasupervisor
         fnv-hash-fast
+        ifaddr
         psutil-home-assistant
         sqlalchemy
       ];
@@ -309,6 +355,9 @@
     "anwb_energie" =
       ps: with ps; [
       ];
+    "any_list" =
+      ps: with ps; [
+      ]; # missing inputs: aioanylist
     "aosmith" =
       ps: with ps; [
         py-aosmith
@@ -432,6 +481,7 @@
       ps: with ps; [
         aiohasupervisor
         arwn-client
+        ifaddr
         paho-mqtt
       ];
     "aseko_pool_live" =
@@ -491,6 +541,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -515,6 +566,7 @@
         aiohasupervisor
         aiousbwatcher
         aurorapy
+        ifaddr
         serialx
       ];
     "aussie_broadband" =
@@ -584,12 +636,14 @@
         aiobotocore
         aiohasupervisor
         cronsim
+        ifaddr
         securetar
       ];
     "axis" =
       ps: with ps; [
         aiohasupervisor
         axis
+        ifaddr
         paho-mqtt
       ];
     "axle_energy" =
@@ -628,6 +682,7 @@
       ps: with ps; [
         aiohasupervisor
         cronsim
+        ifaddr
         securetar
       ];
     "baf" =
@@ -789,6 +844,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         serialx
       ];
     "bluetooth_adapters" =
@@ -849,6 +905,15 @@
         serialx
         zeroconf
       ];
+    "bluetti_modbus" =
+      ps:
+      with ps;
+      [
+        modbus-connection
+        pymodbus
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus; # missing inputs: bluetti-modbus
     "bmw_connected_drive" =
       ps: with ps; [
       ];
@@ -866,6 +931,9 @@
         ifaddr
         zeroconf
       ];
+    "bosch_smart_camera" =
+      ps: with ps; [
+      ]; # missing inputs: bosch-shc-camera-client
     "brands" =
       ps: with ps; [
       ];
@@ -887,7 +955,8 @@
       ];
     "broadlink" =
       ps: with ps; [
-      ]; # missing inputs: broadlink-async
+        broadlink-async
+      ];
     "brother" =
       ps: with ps; [
         brother
@@ -1116,6 +1185,10 @@
       ps: with ps; [
         chess-com-api
       ];
+    "chirpstack" =
+      ps: with ps; [
+        chirpstack-api
+      ]; # missing inputs: lorawan-connection lorawan-connection
     "cielo_home" =
       ps: with ps; [
         cielo-connect-api
@@ -1165,6 +1238,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -1301,6 +1375,7 @@
         crownstone-cloud
         crownstone-sse
         crownstone-uart
+        ifaddr
         serialx
       ];
     "currencylayer" =
@@ -1344,6 +1419,9 @@
         pydeako
         zeroconf
       ];
+    "debug_console" =
+      ps: with ps; [
+      ];
     "debugpy" =
       ps: with ps; [
         debugpy
@@ -1427,6 +1505,7 @@
         aiohasupervisor
         aiousbwatcher
         denon-rs232
+        ifaddr
         serialx
       ];
     "denonavr" =
@@ -1585,12 +1664,14 @@
       ps: with ps; [
         aiohasupervisor
         dropmqttapi
+        ifaddr
         paho-mqtt
       ];
     "dropbox" =
       ps: with ps; [
         aiohasupervisor
         cronsim
+        ifaddr
         python-dropbox-api
         securetar
       ];
@@ -1603,11 +1684,13 @@
         aiohasupervisor
         aiousbwatcher
         dsmr-parser
+        ifaddr
         serialx
       ];
     "dsmr_reader" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "duckdns" =
@@ -1681,6 +1764,9 @@
       ps: with ps; [
         pyeconet
       ];
+    "ecosmart" =
+      ps: with ps; [
+      ]; # missing inputs: aioecosmart
     "ecospar" =
       ps: with ps; [
       ];
@@ -1705,6 +1791,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         pysml
         serialx
       ];
@@ -1822,6 +1909,9 @@
       ps: with ps; [
         energyzero
       ];
+    "engie_be" =
+      ps: with ps; [
+      ]; # missing inputs: aioengiebelgium
     "enigma2" =
       ps: with ps; [
         openwebifpy
@@ -1831,6 +1921,7 @@
         aiohasupervisor
         aiousbwatcher
         enocean-async
+        ifaddr
         serialx
       ];
     "enphase_envoy" =
@@ -1981,6 +2072,7 @@
         dbus-fast
         eurotronic-cometblue-ha
         habluetooth
+        ifaddr
         serialx
       ];
     "event" =
@@ -1993,6 +2085,9 @@
       ps: with ps; [
         pyeverlights
       ];
+    "everything_smart_home" =
+      ps: with ps; [
+      ];
     "evil_genius_labs" =
       ps: with ps; [
         pyevilgenius
@@ -2001,6 +2096,35 @@
       ps: with ps; [
         evohome-async
       ];
+    "exicom_spin_ble" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bleak-smlight
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        gazetteer-matcher
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        ifaddr
+        mutagen
+        pymicro-vad
+        pysmlight
+        pyspeex-noise
+        serialx
+        zeroconf
+      ]; # missing inputs: spinev-ble
     "ezviz" =
       ps: with ps; [
         ha-ffmpeg
@@ -2148,6 +2272,7 @@
         aiohasupervisor
         aiousbwatcher
         flexit-modbus
+        ifaddr
         modbus-connection
         pymodbus
         serialx
@@ -2165,9 +2290,38 @@
       ps: with ps; [
         pyflic
       ];
+    "flic_button" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bleak-smlight
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        gazetteer-matcher
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        ifaddr
+        mutagen
+        pymicro-vad
+        pysmlight
+        pyspeex-noise
+        serialx
+        zeroconf
+      ]; # missing inputs: pyflic-ble
     "flipr" =
       ps: with ps; [
-      ]; # missing inputs: flipr-api
+      ];
     "flo" =
       ps: with ps; [
         aioflo
@@ -2208,6 +2362,9 @@
       ps: with ps; [
         foobot-async
       ];
+    "foreca" =
+      ps: with ps; [
+      ]; # missing inputs: pyforeca
     "forecast_solar" =
       ps: with ps; [
         forecast-solar
@@ -2282,11 +2439,10 @@
       [
         fronius-modbus
         modbus-connection
-        pyfronius
         pymodbus
         tmodbus
       ]
-      ++ modbus-connection.optional-dependencies.tmodbus;
+      ++ modbus-connection.optional-dependencies.tmodbus; # missing inputs: fronius-solarapi
     "frontend" =
       ps: with ps; [
         home-assistant-frontend
@@ -2309,6 +2465,7 @@
     "fully_kiosk" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
         python-fullykiosk
       ];
@@ -2500,6 +2657,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         matter-ble-proxy
         matter-python-client
         pyturbojpeg
@@ -2518,6 +2676,7 @@
       ps: with ps; [
         aiohasupervisor
         cronsim
+        ifaddr
         python-google-drive-api
         securetar
       ];
@@ -2566,15 +2725,14 @@
       ];
     "google_travel_time" =
       ps: with ps; [
-        google-maps-routing
-      ];
+      ]; # missing inputs: python-google-maps-routing-api
     "google_weather" =
       ps: with ps; [
         python-google-weather-api
       ];
     "google_wifi" =
       ps: with ps; [
-      ];
+      ]; # missing inputs: googlewifiapi
     "govee_ble" =
       ps: with ps; [
         aioesphomeapi
@@ -2617,6 +2775,9 @@
     "gpslogger" =
       ps: with ps; [
       ];
+    "grandstream_home" =
+      ps: with ps; [
+      ]; # missing inputs: grandstream-home-api
     "graphite" =
       ps: with ps; [
       ];
@@ -2637,6 +2798,7 @@
       ps: with ps; [
         aiohasupervisor
         greencell-client
+        ifaddr
         paho-mqtt
       ];
     "greeneye_monitor" =
@@ -2680,6 +2842,7 @@
     "hardkernel" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         psutil-home-assistant
       ];
     "hardware" =
@@ -2701,9 +2864,13 @@
     "harvey" =
       ps: with ps; [
       ];
+    "hase_iq" =
+      ps: with ps; [
+      ]; # missing inputs: pyhaseiq
     "hassio" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
       ];
     "havana_shade" =
       ps: with ps; [
@@ -2711,6 +2878,9 @@
     "haveibeenpwned" =
       ps: with ps; [
       ];
+    "haven_iaq" =
+      ps: with ps; [
+      ]; # missing inputs: haveniaq
     "hddtemp" =
       ps: with ps; [
       ];
@@ -2740,6 +2910,9 @@
       ps: with ps; [
         pyhelty
       ];
+    "helty_cloud" =
+      ps: with ps; [
+      ]; # missing inputs: pyheltycloud
     "heos" =
       ps: with ps; [
         pyheos
@@ -2815,13 +2988,16 @@
     "homeassistant_alerts" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
       ];
     "homeassistant_connect_zbt2" =
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
         psutil-home-assistant
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -2830,7 +3006,9 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
         psutil-home-assistant
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -2839,6 +3017,8 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -2847,7 +3027,9 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
         psutil-home-assistant
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -2856,7 +3038,9 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
         psutil-home-assistant
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -2952,9 +3136,14 @@
       ps: with ps; [
         python-hpilo
       ];
+    "hp_printer" =
+      ps: with ps; [
+      ]; # missing inputs: aiohpprinter
     "hr_energy_qube" =
       ps: with ps; [
+        ifaddr
         python-qube-heatpump
+        zeroconf
       ];
     "html5" =
       ps: with ps; [
@@ -3067,6 +3256,9 @@
       ps: with ps; [
         pydrawise
       ];
+    "hydroquebec_peak" =
+      ps: with ps; [
+      ]; # missing inputs: hydropeak-opendata
     "hyperion" =
       ps: with ps; [
         hyperion-py
@@ -3077,8 +3269,7 @@
       ];
     "ialarm" =
       ps: with ps; [
-        pyialarm
-      ];
+      ]; # missing inputs: pyasyncialarm
     "iammeter" =
       ps: with ps; [
         iammeter
@@ -3265,6 +3456,7 @@
       ps: with ps; [
         aiohasupervisor
         elkoep-aio-mqtt
+        ifaddr
         paho-mqtt
       ];
     "influxdb" =
@@ -3332,6 +3524,7 @@
         aiohasupervisor
         aiousbwatcher
         home-assistant-frontend
+        ifaddr
         insteon-frontend-home-assistant
         pyinsteon
         serialx
@@ -3550,6 +3743,13 @@
         tmodbus
       ]
       ++ modbus-connection.optional-dependencies.tmodbus;
+    "kaco_rs485" =
+      ps: with ps; [
+        aiohasupervisor
+        aiousbwatcher
+        ifaddr
+        serialx
+      ]; # missing inputs: kaco-serial
     "kaiser_nienhaus" =
       ps: with ps; [
       ];
@@ -3796,6 +3996,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
         ultraheat-api
       ];
@@ -3952,6 +4153,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         lg-rs232-tv
         serialx
       ];
@@ -3963,6 +4165,9 @@
       ps: with ps; [
         aiolibrenms
       ];
+    "libresync" =
+      ps: with ps; [
+      ]; # missing inputs: aiolibresync
     "lichess" =
       ps: with ps; [
         aiolichess
@@ -4097,7 +4302,7 @@
       ];
     "london_air" =
       ps: with ps; [
-      ];
+      ]; # missing inputs: pylondonair
     "london_underground" =
       ps: with ps; [
         london-tube-status
@@ -4123,6 +4328,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         loqedapi
         matter-ble-proxy
         matter-python-client
@@ -4134,6 +4340,9 @@
         securetar
         serialx
       ];
+    "lorawan" =
+      ps: with ps; [
+      ]; # missing inputs: lorawan-connection
     "lovelace" =
       ps: with ps; [
       ];
@@ -4195,6 +4404,7 @@
     "manual_mqtt" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "map_tiles" =
@@ -4207,6 +4417,18 @@
       ps: with ps; [
         infrared-protocols
       ];
+    "marantz_rs232" =
+      ps: with ps; [
+        aiohasupervisor
+        aiousbwatcher
+        ifaddr
+        serialx
+      ]; # missing inputs: marantz-rs232
+    "marketplace" =
+      ps: with ps; [
+        aiogithubapi
+        home-assistant-frontend
+      ];
     "martec" =
       ps: with ps; [
       ];
@@ -4235,6 +4457,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         matter-ble-proxy
         matter-python-client
         serialx
@@ -4414,6 +4637,9 @@
       ps: with ps; [
         pymiele
       ];
+    "mijn_farmad_apotheek" =
+      ps: with ps; [
+      ]; # missing inputs: aiofarmad
     "mijndomein_energie" =
       ps: with ps; [
       ];
@@ -4498,6 +4724,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -4527,6 +4754,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         phone-modem
         serialx
       ];
@@ -4555,6 +4783,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         pymonoprice
         serialx
       ];
@@ -4575,6 +4804,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         monzopy
@@ -4672,26 +4902,31 @@
     "mqtt" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "mqtt_eventstream" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "mqtt_json" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "mqtt_room" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "mqtt_statestream" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
       ];
     "msteams" =
@@ -4707,7 +4942,9 @@
       ];
     "music_assistant" =
       ps: with ps; [
+        aiohasupervisor
         ha-ffmpeg
+        ifaddr
         music-assistant-client
         mutagen
       ];
@@ -4737,6 +4974,7 @@
     "mysensors" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
         pymysensors
       ];
@@ -4771,6 +5009,9 @@
       ps: with ps; [
         webio-api
       ];
+    "nature_remo" =
+      ps: with ps; [
+      ]; # missing inputs: aionatureremo
     "neato" =
       ps: with ps; [
         pybotvac
@@ -4786,9 +5027,19 @@
       ps: with ps; [
       ];
     "neopool" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
+        aiohasupervisor
+        aiousbwatcher
+        ifaddr
+        modbus-connection
         neopool-modbus
-      ];
+        pymodbus
+        serialx
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus;
     "ness_alarm" =
       ps: with ps; [
         nessclient
@@ -4815,6 +5066,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5052,6 +5304,35 @@
       ps: with ps; [
         ohme
       ];
+    "okok_scale" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bleak-smlight
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        gazetteer-matcher
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        ifaddr
+        mutagen
+        pymicro-vad
+        pysmlight
+        pyspeex-noise
+        serialx
+        zeroconf
+      ]; # missing inputs: okokscale
     "olimpia_splendid" =
       ps: with ps; [
       ];
@@ -5105,6 +5386,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5133,6 +5415,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5343,6 +5626,7 @@
         ha-silabs-firmware-client
         ifaddr
         psutil-home-assistant
+        pygbl
         pyroute2
         python-otbr-api
         serialx
@@ -5387,6 +5671,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5430,6 +5715,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5515,9 +5801,14 @@
     "pglab" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
         pypglab
       ];
+    "philips_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "philips_js" =
       ps: with ps; [
         ha-philipsjs
@@ -5570,6 +5861,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5817,6 +6109,7 @@
     "qbus" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
         qbusmqttapi
       ];
@@ -5905,6 +6198,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -5922,7 +6216,6 @@
       ];
     "radio_browser" =
       ps: with ps; [
-        pycountry
         radios
       ];
     "radio_frequency" =
@@ -5937,6 +6230,9 @@
       ps: with ps; [
         pyrainbird
       ];
+    "rainbowminer" =
+      ps: with ps; [
+      ]; # missing inputs: rainbowminer-api-client
     "rainforest_eagle" =
       ps: with ps; [
         aioeagle
@@ -5947,6 +6243,7 @@
         aiohasupervisor
         aioraven
         aiousbwatcher
+        ifaddr
         serialx
       ];
     "rainmachine" =
@@ -5991,7 +6288,9 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
         psutil-home-assistant
+        pygbl
         serialx
         universal-silabs-flasher
       ];
@@ -6069,6 +6368,7 @@
       ];
     "reolink" =
       ps: with ps; [
+        ha-ffmpeg
         reolink-aio
       ];
     "repairs" =
@@ -6097,6 +6397,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         pyrfxtrx
         serialx
       ];
@@ -6122,8 +6423,7 @@
       ];
     "rituals_perfume_genie" =
       ps: with ps; [
-        pyrituals
-      ];
+      ]; # missing inputs: ritualsgenie
     "rmvtransport" =
       ps: with ps; [
         pyrmvtransport
@@ -6164,6 +6464,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         momonga
         serialx
       ];
@@ -6190,6 +6491,7 @@
         aiohasupervisor
         aiorussound
         aiousbwatcher
+        ifaddr
         serialx
       ];
     "russound_rnet" =
@@ -6208,6 +6510,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         serialx
       ];
     "ruuvitag_ble" =
@@ -6250,8 +6553,7 @@
       ];
     "saj" =
       ps: with ps; [
-        pysaj
-      ];
+      ]; # missing inputs: aiosaj
     "samsam" =
       ps: with ps; [
       ];
@@ -6259,6 +6561,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         samsung-exlink
         serialx
       ];
@@ -6329,6 +6632,9 @@
     "script" =
       ps: with ps; [
       ];
+    "seafile" =
+      ps: with ps; [
+      ]; # missing inputs: aioseafile
     "search" =
       ps: with ps; [
       ];
@@ -6347,6 +6653,9 @@
       ps: with ps; [
         sense-energy
       ];
+    "sensecap_lorawan" =
+      ps: with ps; [
+      ]; # missing inputs: lorawan-connection sensecap-lorawan
     "sensibo" =
       ps: with ps; [
         pysensibo
@@ -6496,6 +6805,7 @@
         aiohasupervisor
         asyncssh
         cronsim
+        ifaddr
         securetar
       ];
     "sharkiq" =
@@ -6546,9 +6856,14 @@
     "silla_prism" =
       ps: with ps; [
         aiohasupervisor
+        ifaddr
         paho-mqtt
         pysillaprism
       ];
+    "silvercrest_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "simplefin" =
       ps: with ps; [
         simplefin4py
@@ -6581,6 +6896,9 @@
       ps: with ps; [
         sisyphus-control
       ];
+    "skoda" =
+      ps: with ps; [
+      ]; # missing inputs: skoda-public-api
     "sky_hub" =
       ps: with ps; [
         pyskyqhub
@@ -6665,6 +6983,9 @@
       ps: with ps; [
         pysmarty2
       ];
+    "smartyplants" =
+      ps: with ps; [
+      ]; # missing inputs: pysmartyplants
     "smhi" =
       ps: with ps; [
         pysmhi
@@ -6681,6 +7002,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         pysmlight
         serialx
       ];
@@ -6737,8 +7059,12 @@
       ps:
       with ps;
       [
+        aiohasupervisor
+        aiousbwatcher
+        ifaddr
         modbus-connection
         pymodbus
+        serialx
         sofar-modbus
         tmodbus
       ]
@@ -6757,6 +7083,7 @@
       [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         modbus-connection
         pymodbus
         serialx
@@ -6776,6 +7103,9 @@
       ps: with ps; [
         solax
       ];
+    "solyx_energy_cloud" =
+      ps: with ps; [
+      ]; # missing inputs: solyx-energy-api-client
     "soma" =
       ps: with ps; [
         pysoma
@@ -6930,6 +7260,35 @@
         discovery30303
         ifaddr
       ];
+    "steamvr_base_station" =
+      ps: with ps; [
+        aioesphomeapi
+        aiohasupervisor
+        aioruuvigateway
+        aioshelly
+        aiousbwatcher
+        bleak
+        bleak-esphome
+        bleak-retry-connector
+        bleak-smlight
+        bluetooth-adapters
+        bluetooth-auto-recovery
+        bluetooth-data-tools
+        dbus-fast
+        esphome-dashboard-api
+        gazetteer-matcher
+        ha-ffmpeg
+        habluetooth
+        hassil
+        home-assistant-intents
+        ifaddr
+        mutagen
+        pymicro-vad
+        pysmlight
+        pyspeex-noise
+        serialx
+        zeroconf
+      ]; # missing inputs: lighthouse-ble
     "steinway_lyngdorf" =
       ps: with ps; [
       ];
@@ -7068,6 +7427,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -7153,6 +7513,10 @@
       ps: with ps; [
         tami4edgeapi
       ];
+    "tank_utility" =
+      ps: with ps; [
+        tank-utility
+      ];
     "tankerkoenig" =
       ps: with ps; [
         aiotankerkoenig
@@ -7165,6 +7529,7 @@
       ps: with ps; [
         aiohasupervisor
         hatasmota
+        ifaddr
         paho-mqtt
       ];
     "tautulli" =
@@ -7187,12 +7552,8 @@
         aiotedee
       ];
     "telegram" =
-      ps:
-      with ps;
-      [
-        python-telegram-bot
-      ]
-      ++ python-telegram-bot.optional-dependencies.socks;
+      ps: with ps; [
+      ];
     "telegram_bot" =
       ps:
       with ps;
@@ -7204,6 +7565,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         pyteleinfo
         serialx
       ];
@@ -7355,6 +7717,9 @@
       ps: with ps; [
         ttn-client
       ];
+    "thethingsnetwork_lorawan" =
+      ps: with ps; [
+      ]; # missing inputs: lorawan-connection lorawan-connection
     "thingspeak" =
       ps: with ps; [
         thingspeak
@@ -7459,6 +7824,7 @@
         bluetooth-data-tools
         dbus-fast
         habluetooth
+        ifaddr
         serialx
         togrill-bluetooth
       ];
@@ -7477,6 +7843,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
         tonewinner-rs232
       ];
@@ -7497,6 +7864,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -7706,6 +8074,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
         upb-lib
       ];
@@ -7750,6 +8119,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
       ];
     "usgs_earthquakes_feed" =
@@ -7796,6 +8166,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
         velbus-aio
       ];
@@ -7987,6 +8358,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -8108,6 +8480,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -8226,6 +8599,9 @@
       ps: with ps; [
         pymitv
       ];
+    "xiaomi_weather" =
+      ps: with ps; [
+      ]; # missing inputs: xiaomi-weather
     "xmpp" =
       ps: with ps; [
         emoji
@@ -8256,6 +8632,7 @@
         hass-nabucasa
         hassil
         home-assistant-intents
+        ifaddr
         matter-ble-proxy
         matter-python-client
         mutagen
@@ -8386,6 +8763,8 @@
         aiohasupervisor
         aiousbwatcher
         ha-silabs-firmware-client
+        ifaddr
+        pygbl
         serialx
         universal-silabs-flasher
         zha
@@ -8428,6 +8807,7 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        ifaddr
         serialx
         zwave-js-server-python
       ];
@@ -8476,6 +8856,7 @@
     "alert"
     "alexa"
     "alexa_devices"
+    "alpha_bidet_infrared"
     "altruist"
     "amberelectric"
     "ambient_network"
@@ -8538,6 +8919,7 @@
     "bayesian"
     "besen"
     "binary_sensor"
+    "bitcoin"
     "bitvis"
     "blackbird"
     "blebox"
@@ -8556,6 +8938,7 @@
     "brands"
     "braviatv"
     "bring"
+    "broadlink"
     "brother"
     "brottsplatskartan"
     "brunt"
@@ -8611,6 +8994,7 @@
     "date"
     "datetime"
     "deako"
+    "debug_console"
     "debugpy"
     "deconz"
     "decora_wifi"
@@ -8734,6 +9118,7 @@
     "flexit"
     "flexit_bacnet"
     "flic"
+    "flipr"
     "flo"
     "flow_it"
     "flume"
@@ -8754,7 +9139,6 @@
     "fritz"
     "fritzbox"
     "fritzbox_callmonitor"
-    "fronius"
     "frontend"
     "frontier_silicon"
     "fuelprices_dk"
@@ -8803,9 +9187,7 @@
     "google_sheets"
     "google_tasks"
     "google_translate"
-    "google_travel_time"
     "google_weather"
-    "google_wifi"
     "govee_ble"
     "govee_light_local"
     "gpsd"
@@ -8818,6 +9200,7 @@
     "greeneye_monitor"
     "group"
     "growatt_server"
+    "gtfs"
     "guardian"
     "guntamatic"
     "habitica"
@@ -8880,7 +9263,6 @@
     "hydrawise"
     "hyperion"
     "hypontech"
-    "ialarm"
     "iaqualink"
     "ibeacon"
     "icloud"
@@ -8949,6 +9331,7 @@
     "karakeep"
     "keenetic_ndms2"
     "kegtron"
+    "keyboard_remote"
     "keymitt_ble"
     "kiosker"
     "kira"
@@ -9008,7 +9391,6 @@
     "logbook"
     "logger"
     "lojack"
-    "london_air"
     "london_underground"
     "lookin"
     "loqed"
@@ -9027,6 +9409,7 @@
     "manual_mqtt"
     "map_tiles"
     "marantz_infrared"
+    "marketplace"
     "marytts"
     "mastodon"
     "matrix"
@@ -9130,6 +9513,7 @@
     "nmap_tracker"
     "nmbs"
     "no_ip"
+    "noaa_tides"
     "nobo_hub"
     "nordpool"
     "notify"
@@ -9210,6 +9594,7 @@
     "persistent_notification"
     "person"
     "pglab"
+    "philips_infrared"
     "philips_js"
     "pi_hole"
     "picnic"
@@ -9300,7 +9685,6 @@
     "ridwell"
     "ring"
     "risco"
-    "rituals_perfume_genie"
     "rmvtransport"
     "roborock"
     "roku"
@@ -9317,7 +9701,6 @@
     "ruuvitag_ble"
     "rympro"
     "sabnzbd"
-    "saj"
     "samsung_exlink"
     "samsung_infrared"
     "samsungtv"
@@ -9355,10 +9738,12 @@
     "sighthound"
     "signal_messenger"
     "silla_prism"
+    "silvercrest_infrared"
     "simplefin"
     "simplepush"
     "simplisafe"
     "siren"
+    "sky_hub"
     "sky_remote"
     "skybell"
     "slack"
@@ -9444,6 +9829,7 @@
     "tailscale"
     "tailwind"
     "tami4"
+    "tank_utility"
     "tankerkoenig"
     "tasmota"
     "tautulli"
@@ -9513,6 +9899,7 @@
     "twilio"
     "twinkly"
     "twitch"
+    "ubus"
     "uhoo"
     "uk_transport"
     "ukraine_alarm"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 77afb3539a51..6365a513db41 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   coreutils,
   fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
   python314Packages,
   replaceVars,
@@ -11,6 +12,7 @@
   inetutils,
   nixosTests,
   home-assistant,
+  tzdata,
   versionCheckHook,
 
   # Look up dependencies of specified components in component-packages.nix
@@ -44,8 +46,6 @@ let
         postPatch = null;
       };
 
-      anthropic = self.anthropic_0;
-
       astral = super.astral.overridePythonAttrs (oldAttrs: rec {
         pname = "astral";
         version = "2.2";
@@ -63,18 +63,6 @@ let
         ];
       });
 
-      livisi = super.livisi.overridePythonAttrs (oldAttrs: rec {
-        version = "0.0.25";
-        src = fetchFromGitHub {
-          owner = "planbnet";
-          repo = "livisi";
-          tag = "v${version}";
-          hash = "sha256-kEkbuZmYzxhrbTdo7eZJYu2N2uJtfspgqepplXvSXFg=";
-        };
-      });
-
-      mcp = self.mcp_1;
-
       notifications-android-tv = super.notifications-android-tv.overridePythonAttrs (oldAttrs: rec {
         version = "0.1.5";
         format = "setuptools";
@@ -122,10 +110,12 @@ let
 
       # internal python packages only consumed by home-assistant itself
       gazetteer-matcher = self.callPackage ./python-modules/gazetteer-matcher { };
+      hassfest = self.callPackage ./python-modules/hassfest { };
       hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
       home-assistant-frontend = self.callPackage ./frontend.nix { };
       home-assistant-intents = self.callPackage ./intents.nix { };
       homeassistant = self.toPythonModule home-assistant;
+      pytest-homeassistant = self.callPackage ./python-modules/pytest-homeassistant { };
       pytest-homeassistant-custom-component =
         self.callPackage ./pytest-homeassistant-custom-component.nix
           { };
@@ -152,7 +142,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.10.4";
+  hassVersion = "2026.11.0";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -173,13 +163,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-RMjpLX8zFslvCkR6jYeinBpbKKYdiC+gdff90S4Dz4w=";
+    hash = "sha256-NYGt64VZiAZSVViO6pgjx7fBk9YgIDMDmKLNSFVsw6Q=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-hBD+y0NKuUs/dyTNgFhAUPDO64VsFu5wICwkA31iI4o=";
+    hash = "sha256-Wl5q84B5PVOrN/2c5ben4ApAinJYkj/nXQYQ4xo5RGg=";
   };
 
   build-system = with python3Packages; [
@@ -195,6 +185,13 @@ python3Packages.buildPythonApplication rec {
 
   # leave this in, so users don't have to constantly update their downstream patch handling
   patches = [
+    # Skip environment check
+    ./patches/skip-environment-check.patch
+
+    # Fix verify_event_loop_thread when HomeAssistant is patched
+    # based upon https://github.com/home-assistant/core/pull/188003
+    ./patches/verify-event-loop-thread.patch
+
     # Follow symlinks in /var/lib/hass/www
     ./patches/static-follow-symlinks.patch
 
@@ -215,6 +212,12 @@ python3Packages.buildPythonApplication rec {
     (replaceVars ./patches/coreutils-path.patch {
       echo = lib.getExe' coreutils "echo";
     })
+
+    (fetchpatch {
+      name = "aiobotocore-3.10-compat.patch";
+      url = "https://github.com/home-assistant/core/commit/6d28a711aff72057de63bb1094cc8edea5cf5057.patch";
+      hash = "sha256-J23tSnOxIvjaMq4UoVnHo1q/AeJwXJpjpp5PAYq/nqo=";
+    })
   ];
 
   postPatch = ''
@@ -260,7 +263,7 @@ python3Packages.buildPythonApplication rec {
     hass-nabucasa
     home-assistant-bluetooth
     home-assistant-intents
-    httpx
+    httpx2
     ifaddr
     infrared-protocols
     jinja2
@@ -275,6 +278,7 @@ python3Packages.buildPythonApplication rec {
     pyjwt
     pymicro-vad
     pyopenssl
+    pyserial
     pyspeex-noise
     python-slugify
     pyturbojpeg
@@ -285,6 +289,7 @@ python3Packages.buildPythonApplication rec {
     sqlalchemy
     standard-aifc
     standard-telnetlib
+    truststore
     typing-extensions
     ulid-transform
     urllib3
@@ -306,10 +311,12 @@ python3Packages.buildPythonApplication rec {
 
   requirementsTest = with python3Packages; [
     # test infrastructure (selectively from requirement_test.txt)
+    hassfest
     freezegun
     pytest-asyncio
     pytest-aiohttp
     pytest-freezer
+    pytest-homeassistant
     pytest-socket
     pytest-timeout
     pytest-unordered
@@ -325,7 +332,11 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs =
     requirementsTest
-    ++ [ versionCheckHook ]
+    ++ [
+      versionCheckHook
+      # Needed by tests/util/test_logging.py::test_log_formatter_timestamp
+      tzdata
+    ]
     ++ (with python3Packages; [
       # Used in tests/non_packaged_scripts/test_alexa_locales.py
       beautifulsoup4
@@ -337,6 +348,8 @@ python3Packages.buildPythonApplication rec {
       mypy
       # Used in tests/scripts/check_requirements/test_gate.py
       pygithub
+      # Used in tests/helpers/test_storage.py
+      sensor-state-data
     ])
     ++ lib.concatMap (component: getPackages component python3Packages) [
       # some components are needed even if tests in tests/components are disabled
@@ -357,10 +370,11 @@ python3Packages.buildPythonApplication rec {
   ];
 
   disabledTestPaths = [
-    # we neither run nor distribute hassfest
-    "tests/hassfest"
     # we don't care about code quality
     "tests/pylint"
+    "tests/script"
+    # requires git
+    "tests/scripts/test_sync_custom_integrations.py::test_ensure_ignored_escapes_and_keeps_own_line"
     # redundant component import test, which would make debugpy & sentry expensive to review
     "tests/test_circular_imports.py"
     # don't bulk test all components
@@ -369,10 +383,10 @@ python3Packages.buildPythonApplication rec {
     "tests/test_config.py::test_merge"
     # checks whether pip is installed
     "tests/util/test_package.py::test_check_package_fragment"
+    # we patch that exact error case out
+    "tests/test_main.py::test_validate_environment"
     # flaky
     "tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup"
-    # [2026.9.4] orjson error message mismatch
-    "tests/helpers/test_storage.py::test_loading_corrupt_core_file"
   ];
 
   preCheck = ''
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 8cb35caa431f..8f1cea7a67fa 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20260930.5";
+  version = "20261028.4";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-nMA7PSpD6TxuV8wgsyLJjM5hvno118HfECHiedItH5s=";
+    hash = "sha256-5eWbguY7KIMj01iGJy8uSQ7mL2x6qixW5+9F4wDUR1c=";
   };
 
   # there is nothing to strip in this package
diff --git a/pkgs/servers/home-assistant/patches/skip-environment-check.patch b/pkgs/servers/home-assistant/patches/skip-environment-check.patch
new file mode 100644
index 000000000000..1d545f4401ed
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/skip-environment-check.patch
@@ -0,0 +1,18 @@
+diff --git a/homeassistant/__main__.py b/homeassistant/__main__.py
+index 8a7772fcc27..ea8bb79536d 100644
+--- a/homeassistant/__main__.py
++++ b/homeassistant/__main__.py
+@@ -16,13 +16,6 @@ FAULT_LOG_FILENAME = "home-assistant.log.fault"
+ 
+ def validate_environment() -> None:
+     """Validate that Home Assistant is started from a container or a venv."""
+-    if not is_virtual_env() and not is_docker_env():
+-        print(
+-            "Home Assistant must be run in a Python virtual environment or a container.",
+-            file=sys.stderr,
+-        )
+-        sys.exit(1)
+-
+ 
+ def validate_os() -> None:
+     """Validate that Home Assistant is running in a supported operating system."""
diff --git a/pkgs/servers/home-assistant/patches/verify-event-loop-thread.patch b/pkgs/servers/home-assistant/patches/verify-event-loop-thread.patch
new file mode 100644
index 000000000000..9eb3f4f672e0
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/verify-event-loop-thread.patch
@@ -0,0 +1,23 @@
+diff --git a/homeassistant/core.py b/homeassistant/core.py
+--- a/homeassistant/core.py
++++ b/homeassistant/core.py
+@@ -246,7 +246,7 @@ def decorator(func: Callable[_P, _R]) -> Callable[_P, _R]:
+ 
+         def resolve_get_hass(obj: Any) -> HomeAssistant:
+             nonlocal get_hass
+-            if isinstance(obj, HomeAssistant):
++            if isinstance(obj, _HomeAssistant):
+                 get_hass = _get_hass_identity
+             elif hasattr(obj, "hass"):
+                 get_hass = _get_hass_public
+@@ -1341,6 +1341,11 @@ class HomeAssistant:
+             _LOGGER.warning("Shutdown stage '%s': still running: %s", stage, task)
+ 
+ 
++# Tests patch homeassistant.core.HomeAssistant with a function.
++# verify_event_loop_thread uses this reference so isinstance keeps working.
++_HomeAssistant = HomeAssistant
++
++
+ class Context:
+     """The context that triggered something."""
diff --git a/pkgs/servers/home-assistant/python-modules/hassfest/default.nix b/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
new file mode 100644
index 000000000000..142c3d959bcd
--- /dev/null
+++ b/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  home-assistant,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+  ruff,
+}:
+
+buildPythonPackage {
+  pname = "hassfest";
+  pyproject = true;
+
+  inherit (home-assistant) version src;
+
+  sourceRoot = "${home-assistant.src.name}/packages/hassfest";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "hassfest" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ruff
+  ];
+
+  meta = home-assistant.meta // {
+    description = "Validate Home Asisstant integrations";
+  };
+}
diff --git a/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix b/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix
new file mode 100644
index 000000000000..40724f9a58a9
--- /dev/null
+++ b/pkgs/servers/home-assistant/python-modules/pytest-homeassistant/default.nix
@@ -0,0 +1,90 @@
+{
+  buildPythonPackage,
+  home-assistant,
+  pyprojectVersionPatchHook,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  bleak-retry-connector,
+  freezegun,
+  paho-mqtt,
+  pytest,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytest-freezer,
+  pytest-socket,
+  pytest-xdist,
+  requests-mock,
+  respx,
+  syrupy,
+
+  # optional-dependencies
+  aiohasupervisor,
+  aiousbwatcher,
+  bluetooth-adapters,
+  bluetooth-auto-recovery,
+  bluetooth-data-tools,
+  habluetooth,
+  serialx,
+  infrared-protocols,
+  rf-protocols,
+}:
+
+buildPythonPackage {
+  pname = "pytest-homeassistant";
+  pyproject = true;
+
+  inherit (home-assistant) version src;
+
+  sourceRoot = "${home-assistant.src.name}/packages/pytest-homeassistant";
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleak-retry-connector
+    freezegun
+    paho-mqtt
+    pytest
+    pytest-aiohttp
+    pytest-asyncio
+    pytest-freezer
+    pytest-socket
+    pytest-xdist
+    requests-mock
+    respx
+    syrupy
+  ];
+
+  pythonRelaxDeps = [
+    "pytest"
+    "syrupy"
+  ];
+
+  pythonRemoveDeps = [ "homeassistant" ]; # circular
+
+  optional-dependencies = {
+    bluetooth = [
+      aiohasupervisor
+      aiousbwatcher
+      bluetooth-adapters
+      bluetooth-auto-recovery
+      bluetooth-data-tools
+      habluetooth
+      serialx
+    ];
+    infrared = [
+      infrared-protocols
+    ];
+    radio-frequency = [
+      rf-protocols
+    ];
+  };
+
+  meta = home-assistant.meta // {
+    description = "Pytest fixtures and test helpers for Home Assistant";
+  };
+}
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 3f142d43dd4a..3982d01237db 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -24,7 +24,7 @@ let
     backup = getComponentDeps "homeassistant_hardware";
     bluetooth = getComponentDeps "switchbot";
     braviatv = getComponentDeps "ssdp";
-    bthome = getComponentDeps "frontend";
+    bthome = getComponentDeps "frontend" ++ getComponentDeps "switchbot";
     camera = getComponentDeps "stream";
     deconz = getComponentDeps "frontend";
     elkm1 = getComponentDeps "frontend";
@@ -67,10 +67,12 @@ let
       "stream"
     ];
     matter = getComponentDeps "homeassistant_hardware";
+    mcp_server = getComponentDeps "frontend";
     miele = getComponentDeps "cloud";
     mobile_app = getComponentDeps "frontend";
     mopeka = getComponentDeps "switchbot";
     mqtt = getComponentDeps "homeassistant_hardware";
+    music_assistant = getComponentDeps "homeassistant_hardware";
     nest = [
       av
     ];
@@ -115,18 +117,16 @@ let
   };
 
   extraDisabledTestPaths = {
-    ecovacs = [
-      # [2026.7.2] Outdated snapshots
-      "tests/components/ecovacs/test_vacuum.py::test_clean_area_room_from_not_current_map"
-      "tests/components/ecovacs/test_vacuum.py::test_clean_area_no_map"
-      "tests/components/ecovacs/test_vacuum.py::test_clean_area_invalid_map_id"
-    ];
     jellyfin = [
       # AssertionError: assert 'audio/x-flac' == 'audio/flac'
       "tests/components/jellyfin/test_media_source.py::test_resolve"
       "tests/components/jellyfin/test_media_source.py::test_audio_codec_resolve"
       "tests/components/jellyfin/test_media_source.py::test_music_library"
     ];
+    mastodon = [
+      # [2026.11.0] Our MIME database is more complete and recognises the midi extension
+      "tests/components/mastodon/test_services.py::test_service_post_media_source_errors[payload4-media_type_unknown]"
+    ];
     minecraft_server = [
       # FileNotFoundError: [Errno 2] No such file or directory: '/etc/resolv.conf'
       "tests/components/minecraft_server/test_binary_sensor.py"
@@ -134,6 +134,10 @@ let
       "tests/components/minecraft_server/test_init.py"
       "tests/components/minecraft_server/test_sensor.py"
     ];
+    reolink = [
+      # [2026.11.0] fixture wants a bare path to ffmpeg
+      "tests/components/reolink/test_services.py::test_snapshot_past_service"
+    ];
     systemmonitor = [
       # sandbox doesn't grant access to /sys/class/power_supply
       "tests/components/systemmonitor/test_config_flow.py::test_add_and_remove_processes"
@@ -145,10 +149,6 @@ let
       # intent fixture mismatch on aarch64
       "test_error_no_device_on_floor"
     ];
-    homeassistant_connect_zbt2 = [
-      # [2026.6.1] AssertionError: assert <ConfigEntryState.LOADED: 'loaded'> is <ConfigEntryState.SETUP_RETRY: 'setup_retry'>
-      "test_usb_device_reactivity"
-    ];
     homeassistant = [
       # disabled via nixos-was-never-supported.patch
       "test_deprecated_installation_issue_core"
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index f4b4868b3dca..0c5a36ac5cf8 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -111,7 +111,7 @@ def parse_components(version: str = "master"):
                 components_with_tests.append(entry.name)
 
         sys.path.append(core_path)
-        from script.hassfest.model import Config, Integration  # type: ignore
+        from packages.hassfest.hassfest.model import Config, Integration  # type: ignore
 
         config = Config(
             root=pathlib.Path(core_path),
@@ -347,5 +347,4 @@ def main() -> None:
 if __name__ == "__main__":
     run_sync(["pyright", __file__])
     run_sync(["ruff", "check", "--ignore=E501,EXE", __file__])
-    run_sync(["isort", __file__])
     main()
diff --git a/pkgs/servers/home-assistant/update.py b/pkgs/servers/home-assistant/update.py
index 89af32f6abf1..f8f910086bb1 100755
--- a/pkgs/servers/home-assistant/update.py
+++ b/pkgs/servers/home-assistant/update.py
@@ -207,9 +207,15 @@ class HomeAssistant:
         new_hash = await Nurl.prefetch(
             "https://pypi.org/project/home_assistant_frontend/",
             new_version,
-            "-A", "format", "wheel",
-            "-A", "dist", "py3",
-            "-A", "python", "py3"
+            "--arg-str",
+            "format",
+            "wheel",
+            "--arg-str",
+            "dist",
+            "py3",
+            "--arg-str",
+            "python",
+            "py3",
         )
         print(f"frontend: {old_hash} -> {new_hash}")
 
