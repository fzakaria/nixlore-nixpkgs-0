From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Wed, 07 Oct 2026 16:30:24 +0000
Message-ID: <571402.patch.cd345d605dbb@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/cd345d605dbb5a491822a0c645b5a6e26b1605a7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/component-packages.nix     | 201 +++++++++++++-----
 pkgs/servers/home-assistant/default.nix       | 124 +----------
 pkgs/servers/home-assistant/frontend.nix      |   4 +-
 pkgs/servers/home-assistant/tests.nix         |   5 +-
 .../update-component-packages.py              |   2 -
 5 files changed, 153 insertions(+), 183 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 8ebb86717a0c..955903dac31d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.9.4";
+  version = "2026.10.0";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -521,6 +521,9 @@
       ps: with ps; [
         pyaussiebb
       ];
+    "austroflamm" =
+      ps: with ps; [
+      ];
     "autarco" =
       ps: with ps; [
         autarco
@@ -589,6 +592,9 @@
         axis
         paho-mqtt
       ];
+    "axle_energy" =
+      ps: with ps; [
+      ]; # missing inputs: aioaxlevpp
     "azure_data_explorer" =
       ps:
       with ps;
@@ -698,6 +704,9 @@
       ps: with ps; [
         blockchain
       ];
+    "bitvis" =
+      ps: with ps; [
+      ]; # missing inputs: bitvis-protobuf
     "bizkaibus" =
       ps: with ps; [
         bizkaibus
@@ -876,7 +885,7 @@
       ];
     "broadlink" =
       ps: with ps; [
-        broadlink
+        python-broadlink
       ];
     "brother" =
       ps: with ps; [
@@ -1600,9 +1609,6 @@
         aiohasupervisor
         paho-mqtt
       ];
-    "dublin_bus_transport" =
-      ps: with ps; [
-      ];
     "duckdns" =
       ps: with ps; [
       ];
@@ -1674,6 +1680,9 @@
       ps: with ps; [
         pyeconet
       ];
+    "ecospar" =
+      ps: with ps; [
+      ];
     "ecovacs" =
       ps: with ps; [
         deebot-client
@@ -1925,10 +1934,6 @@
       ps: with ps; [
         essent-dynamic-pricing
       ];
-    "etherscan" =
-      ps: with ps; [
-        python-etherscan-api
-      ];
     "eufy" =
       ps: with ps; [
         lakeside
@@ -2620,6 +2625,10 @@
         greeclimate
         ifaddr
       ];
+    "gree_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "green_planet_energy" =
       ps: with ps; [
         greenplanet-energy-api
@@ -2653,6 +2662,9 @@
       ps: with ps; [
         guntamatic
       ];
+    "haas_sohn" =
+      ps: with ps; [
+      ];
     "habitica" =
       ps: with ps; [
         habiticalib
@@ -2737,6 +2749,9 @@
         here-routing
         here-transit
       ];
+    "heta" =
+      ps: with ps; [
+      ];
     "hexaom" =
       ps: with ps; [
       ];
@@ -2990,8 +3005,7 @@
       ];
     "huisbaasje" =
       ps: with ps; [
-        energyflip-client
-      ];
+      ]; # missing inputs: energyflip-api-client
     "humidifier" =
       ps: with ps; [
       ];
@@ -3239,6 +3253,9 @@
       ps: with ps; [
         indevolt-api
       ];
+    "indi_allsky" =
+      ps: with ps; [
+      ]; # missing inputs: aioindiallsky
     "indianamichiganpower" =
       ps: with ps; [
       ];
@@ -3371,8 +3388,7 @@
       ];
     "ipp" =
       ps: with ps; [
-        pyipp
-      ];
+      ]; # missing inputs: aioipp
     "iqvia" =
       ps: with ps; [
         numpy
@@ -3521,6 +3537,15 @@
       ps: with ps; [
         pyjvcprojector
       ];
+    "kaco_modbus" =
+      ps:
+      with ps;
+      [
+        modbus-connection
+        pymodbus
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus; # missing inputs: kaco-modbus
     "kaiser_nienhaus" =
       ps: with ps; [
       ];
@@ -3951,10 +3976,8 @@
       ];
     "lifx" =
       ps: with ps; [
-        aiolifx
-        aiolifx-effects
-        aiolifx-themes
         ifaddr
+        lifx-async
       ];
     "lifx_cloud" =
       ps: with ps; [
@@ -3983,10 +4006,6 @@
     "linksys_smart" =
       ps: with ps; [
       ];
-    "linode" =
-      ps: with ps; [
-        linode-api
-      ];
     "linux_battery" =
       ps: with ps; [
         batinfo
@@ -4684,7 +4703,9 @@
       ];
     "music_assistant" =
       ps: with ps; [
+        ha-ffmpeg
         music-assistant-client
+        mutagen
       ];
     "mutesync" =
       ps: with ps; [
@@ -4698,6 +4719,9 @@
       ps: with ps; [
         home-assistant-frontend
       ];
+    "my_pv" =
+      ps: with ps; [
+      ]; # missing inputs: my-pv
     "myneomitis" =
       ps: with ps; [
         pyaxencoapi
@@ -5012,6 +5036,9 @@
     "ogemray" =
       ps: with ps; [
       ];
+    "ogeneral" =
+      ps: with ps; [
+      ];
     "ohmconnect" =
       ps: with ps; [
         defusedxml
@@ -5116,6 +5143,9 @@
       ps: with ps; [
         aio-ownet
       ];
+    "onida_infrared" =
+      ps: with ps; [
+      ];
     "onkyo" =
       ps: with ps; [
         aioonkyo
@@ -5282,10 +5312,6 @@
         serialx
         zeroconf
       ];
-    "oru" =
-      ps: with ps; [
-        oru
-      ];
     "oru_opower" =
       ps: with ps; [
       ];
@@ -5297,6 +5323,10 @@
       ps: with ps; [
         pyosoenergyapi
       ];
+    "osram_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "osramlightify" =
       ps: with ps; [
         lightify
@@ -5463,6 +5493,10 @@
     "permobil" =
       ps: with ps; [
       ];
+    "persang_infrared" =
+      ps: with ps; [
+        infrared-protocols
+      ];
     "persistent_notification" =
       ps: with ps; [
       ];
@@ -5898,10 +5932,6 @@
       ps: with ps; [
         pyrainbird
       ];
-    "raincloud" =
-      ps: with ps; [
-        raincloudy
-      ];
     "rainforest_eagle" =
       ps: with ps; [
         aioeagle
@@ -6006,8 +6036,7 @@
       ];
     "rejseplanen" =
       ps: with ps; [
-        rjpl
-      ];
+      ]; # missing inputs: pyrejseplan
     "remember_the_milk" =
       ps: with ps; [
         aiortm
@@ -6240,7 +6269,6 @@
         ifaddr
         samsungctl
         samsungtvws
-        wakeonlan
       ]
       ++ samsungctl.optional-dependencies.websocket
       ++ samsungtvws.optional-dependencies.async
@@ -6500,9 +6528,6 @@
     "siemens" =
       ps: with ps; [
       ];
-    "sigfox" =
-      ps: with ps; [
-      ];
     "sighthound" =
       ps: with ps; [
         pillow
@@ -6523,9 +6548,12 @@
         simplefin4py
       ];
     "simplepush" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
         simplepush
-      ];
+      ]
+      ++ simplepush.optional-dependencies.legacy;
     "simplisafe" =
       ps: with ps; [
         simplisafe-python
@@ -6652,6 +6680,7 @@
       ];
     "smtp" =
       ps: with ps; [
+        aiosmtplib
       ];
     "smud" =
       ps: with ps; [
@@ -6716,10 +6745,18 @@
         solaredge-web
         sqlalchemy
       ];
-    "solaredge_local" =
-      ps: with ps; [
-        solaredge-local
-      ];
+    "solaredge_modbus" =
+      ps:
+      with ps;
+      [
+        aiohasupervisor
+        aiousbwatcher
+        modbus-connection
+        pymodbus
+        serialx
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus; # missing inputs: solaredged
     "solarlog" =
       ps: with ps; [
         solarlog-cli
@@ -6886,10 +6923,19 @@
         discovery30303
         ifaddr
       ];
-    "stiebel_eltron" =
+    "steinway_lyngdorf" =
       ps: with ps; [
-        pystiebeleltron
       ];
+    "stiebel_eltron" =
+      ps:
+      with ps;
+      [
+        modbus-connection
+        pymodbus
+        pystiebeleltron
+        tmodbus
+      ]
+      ++ modbus-connection.optional-dependencies.tmodbus;
     "stookwijzer" =
       ps: with ps; [
         stookwijzer
@@ -6925,6 +6971,9 @@
       ps: with ps; [
         pysrdaligateway
       ];
+    "sunsynk" =
+      ps: with ps; [
+      ]; # missing inputs: sunsynk-api-client
     "sunweg" =
       ps: with ps; [
       ];
@@ -7096,10 +7145,6 @@
       ps: with ps; [
         tami4edgeapi
       ];
-    "tank_utility" =
-      ps: with ps; [
-        tank-utility
-      ];
     "tankerkoenig" =
       ps: with ps; [
         aiotankerkoenig
@@ -7190,9 +7235,35 @@
       ];
     "teslemetry" =
       ps: with ps; [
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
         tesla-fleet-api
         teslemetry-stream
-      ];
+        zeroconf
+      ]; # missing inputs: aiopowerwall
     "tessie" =
       ps: with ps; [
         tesla-fleet-api
@@ -7201,6 +7272,9 @@
     "text" =
       ps: with ps; [
       ];
+    "theben_conexa" =
+      ps: with ps; [
+      ]; # missing inputs: theben-conexa-smgw
     "thermador" =
       ps: with ps; [
       ];
@@ -7289,6 +7363,9 @@
         python-otbr-api
         zeroconf
       ];
+    "threema" =
+      ps: with ps; [
+      ]; # missing inputs: aiothreema
     "threshold" =
       ps: with ps; [
       ];
@@ -7510,10 +7587,6 @@
       ps: with ps; [
         pytransportnsw
       ];
-    "travisci" =
-      ps: with ps; [
-        travispy
-      ];
     "trend" =
       ps: with ps; [
         fnv-hash-fast
@@ -7803,6 +7876,9 @@
       ps: with ps; [
         aioaquarite
       ];
+    "vitesy" =
+      ps: with ps; [
+      ]; # missing inputs: aiovitesy
     "vivotek" =
       ps: with ps; [
         libpyvivotek
@@ -7991,6 +8067,9 @@
       ps: with ps; [
         pywilight
       ];
+    "willow" =
+      ps: with ps; [
+      ]; # missing inputs: pywillow
     "window" =
       ps: with ps; [
       ];
@@ -8285,10 +8364,6 @@
       ps: with ps; [
         pyzerproc
       ];
-    "zestimate" =
-      ps: with ps; [
-        xmltodict
-      ];
     "zeversolar" =
       ps: with ps; [
         zeversolar
@@ -8332,6 +8407,9 @@
       ps: with ps; [
         zm-py
       ];
+    "zonneplan" =
+      ps: with ps; [
+      ]; # missing inputs: pyzonneplan
     "zwave_js" =
       ps: with ps; [
         aiohasupervisor
@@ -8538,6 +8616,7 @@
     "diagnostics"
     "dialogflow"
     "directv"
+    "discogs"
     "discord"
     "discovergy"
     "dlink"
@@ -8719,6 +8798,7 @@
     "gpslogger"
     "graphite"
     "gree"
+    "gree_infrared"
     "green_planet_energy"
     "greencell"
     "greeneye_monitor"
@@ -8775,7 +8855,6 @@
     "huawei_lte"
     "hue"
     "hue_ble"
-    "huisbaasje"
     "humidifier"
     "humidity"
     "hunterdouglas_powerview"
@@ -8829,7 +8908,6 @@
     "iotawatt"
     "iotty"
     "ipma"
-    "ipp"
     "iqvia"
     "irm_kmi"
     "iron_os"
@@ -8894,6 +8972,7 @@
     "liebherr"
     "life360"
     "lifx"
+    "lifx_cloud"
     "light"
     "linkplay"
     "litejet"
@@ -9088,6 +9167,7 @@
     "oralb"
     "orvibo"
     "osoenergy"
+    "osram_infrared"
     "otbr"
     "otp"
     "ouman_eh_800"
@@ -9107,6 +9187,7 @@
     "peco"
     "pegel_online"
     "permobil"
+    "persang_infrared"
     "persistent_notification"
     "person"
     "pglab"
@@ -9140,6 +9221,7 @@
     "prowl"
     "proximity"
     "proxmoxve"
+    "proxy"
     "prusalink"
     "ps4"
     "ptdevices"
@@ -9149,6 +9231,7 @@
     "push"
     "pushbullet"
     "pushover"
+    "pushsafer"
     "pvoutput"
     "pvpc_hourly_pricing"
     "pyload"
@@ -9249,7 +9332,6 @@
     "shelly"
     "shopping_list"
     "sia"
-    "sigfox"
     "sighthound"
     "signal_messenger"
     "silla_prism"
@@ -9355,7 +9437,6 @@
     "template"
     "tesla_fleet"
     "tesla_wall_connector"
-    "teslemetry"
     "tessie"
     "text"
     "thermobeacon"
@@ -9452,6 +9533,7 @@
     "vodafone_station"
     "voicerss"
     "voip"
+    "volkszaehler"
     "volumio"
     "volvo"
     "wake_on_lan"
@@ -9491,6 +9573,7 @@
     "wolflink"
     "workday"
     "worldclock"
+    "worldtidesinfo"
     "ws66i"
     "wsdot"
     "wyoming"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a075201e6b16..98e2b9961328 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -43,31 +43,6 @@ let
         postPatch = null;
       };
 
-      aioskybell = super.aioskybell.overridePythonAttrs (oldAttrs: rec {
-        version = "22.7.0";
-        src = fetchFromGitHub {
-          owner = "tkdrob";
-          repo = "aioskybell";
-          tag = version;
-          hash = "sha256-aBT1fDFtq1vasTvCnAXKV2vmZ6LBLZqRCiepv1HDJ+Q=";
-        };
-      });
-
-      aiowatttime = super.aiowatttime.overridePythonAttrs (oldAttrs: rec {
-        version = "0.1.1";
-        src = fetchFromGitHub {
-          owner = "bachya";
-          repo = "aiowatttime";
-          tag = version;
-          hash = "sha256-tWnxGLJT+CRFvkhxFamHxnLXBvoR8tfOvzH1o1i5JJg=";
-        };
-        postPatch = ''
-          substituteInPlace pyproject.toml --replace-fail \
-            '"setuptools >= 35.0.2", "wheel >= 0.29.0", "poetry>=0.12"' \
-            '"poetry-core"'
-        '';
-      });
-
       astral = super.astral.overridePythonAttrs (oldAttrs: rec {
         pname = "astral";
         version = "2.2";
@@ -85,21 +60,6 @@ let
         ];
       });
 
-      caldav = self.caldav_2;
-
-      gspread = super.gspread.overridePythonAttrs (oldAttrs: rec {
-        version = "5.12.4";
-        src = fetchFromGitHub {
-          owner = "burnash";
-          repo = "gspread";
-          tag = "v${version}";
-          hash = "sha256-i+QbnF0Y/kUMvt91Wzb8wseO/1rZn9xzeA5BWg1haks=";
-        };
-        dependencies = with self; [
-          requests
-        ];
-      });
-
       livisi = super.livisi.overridePythonAttrs (oldAttrs: rec {
         version = "0.0.25";
         src = fetchFromGitHub {
@@ -133,46 +93,6 @@ let
         doCheck = false; # no tests
       });
 
-      plexapi = super.plexapi.overrideAttrs (oldAttrs: rec {
-        version = "4.15.16";
-        src = fetchFromGitHub {
-          owner = "pkkid";
-          repo = "python-plexapi";
-          tag = version;
-          hash = "sha256-NwGGNN6LC3gvE8zoVL5meNWMbqZjJ+6PcU2ebJTfJmU=";
-        };
-
-        # ancient pinned version requires pkg_resources
-        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
-          self.setuptools_80
-        ];
-      });
-
-      # Pinned due to API changes in 0.1.0
-      poolsense = super.poolsense.overridePythonAttrs (oldAttrs: rec {
-        version = "0.0.8";
-        src = fetchPypi {
-          pname = "poolsense";
-          inherit version;
-          hash = "sha256-17MHrYRmqkH+1QLtgq2d6zaRtqvb9ju9dvPt9gB2xCc=";
-        };
-      });
-
-      py-madvr2 = super.py-madvr2.overridePythonAttrs (oldAttrs: rec {
-        version = "1.6.40";
-        src = fetchFromGitHub {
-          owner = "iloveicedgreentea";
-          repo = "py-madvr";
-          tag = "v${version}";
-          hash = "sha256-0IX57Sa/oXGiViD39FVBRa2jxuKuZ3UNsOTHwuBdmWs=";
-        };
-        pythonImportsCheck = [ "madvr" ];
-        disabledTests = oldAttrs.disabledTests ++ [
-          "test_async_add_tasks"
-          "test_send_heartbeat"
-        ];
-      });
-
       pyflume = super.pyflume.overridePythonAttrs (oldAttrs: rec {
         version = "0.6.5";
         src = fetchFromGitHub {
@@ -186,30 +106,6 @@ let
         ];
       });
 
-      pysnooz = super.pysnooz.overridePythonAttrs (oldAttrs: rec {
-        version = "0.8.6";
-        src = fetchFromGitHub {
-          owner = "AustinBrunkhorst";
-          repo = "pysnooz";
-          tag = "v${version}";
-          hash = "sha256-hJwIObiuFEAVhgZXYB9VCeAlewBBnk0oMkP83MUCpyU=";
-        };
-        patches = [ ];
-        doCheck = false;
-      });
-
-      pytradfri = super.pytradfri.overridePythonAttrs (oldAttrs: rec {
-        version = "9.0.1";
-        src = fetchFromGitHub {
-          owner = "home-assistant-libs";
-          repo = "pytradfri";
-          tag = version;
-          hash = "sha256-xOdTzG0bF5p1QpkXv2btwrVugQRjSwdAj8bXcC0IoQg=";
-        };
-        patches = [ ];
-        doCheck = false;
-      });
-
       serialx = super.serialx.overridePythonAttrs (oldAttrs: {
         # many components use the serialx[esphome] implicitly
         dependencies = oldAttrs.dependencies or [ ] ++ oldAttrs.optional-dependencies.esphome;
@@ -251,7 +147,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.9.4";
+  hassVersion = "2026.10.0";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -272,13 +168,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-DoJ0Y0v6Q+ZoXGcLWHxiPw0ZVAELCTGp/9k3FlgZbm8=";
+    hash = "sha256-gc+GOGp11aFzSq8tG8q2gWq8m5KlnH1nXGGW5K0u2qw=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-MKb9e2NJnJlZvpVnxLffuMFzFGbeZ6sm5VmKutGrv/c=";
+    hash = "sha256-kQUNAkwDK4X4cBR3NS0QRwZWLYp1ydos/kkMI+qhPpI=";
   };
 
   build-system = with python3Packages; [
@@ -306,9 +202,6 @@ python3Packages.buildPythonApplication rec {
     # No scaring our users about our install method
     ./patches/nixos-was-never-supported.patch
 
-    # Fix portainer hang due to missing fixture autouse
-    ./patches/portainer-fixture-autouse.patch
-
     # Patch path to ffmpeg binary
     (replaceVars ./patches/ffmpeg-path.patch {
       ffmpeg = "${lib.getExe ffmpeg-headless}";
@@ -319,11 +212,7 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace tests/test_core_config.py --replace-fail '"/usr"' "\"$NIX_BUILD_TOP/media\""
 
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==78.1.1" setuptools
-
-    # https://github.com/RenierM26/pyEzvizApi/commit/ae0651ea93f031e94e7286fa3439fcc12acfb001
-    substituteInPlace homeassistant/components/ezviz/switch.py \
-      --replace-fail "SupportFulldayRecord" "SupportFullDayRecord"
+      --replace-fail "setuptools==84.0.0" setuptools
   '';
 
   pythonRemoveDeps = [
@@ -358,8 +247,8 @@ python3Packages.buildPythonApplication rec {
     fnv-hash-fast
     gazetteer-matcher
     ha-ffmpeg
-    hass-nabucasa
     hassil
+    hass-nabucasa
     home-assistant-bluetooth
     home-assistant-intents
     httpx
@@ -390,9 +279,6 @@ python3Packages.buildPythonApplication rec {
     typing-extensions
     ulid-transform
     urllib3
-    voluptuous
-    voluptuous-openapi
-    voluptuous-serialize
     webrtc-models
     yarl
     zeroconf
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index b69e24bf8860..bef5a8329382 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20260826.7";
+  version = "20260930.2";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-onFP3Bup+sKeOArjtXo3oaBMvG8PWL/zRYwigbkVKpQ=";
+    hash = "sha256-KNnXHfY+lr0xg9NCXAw7pARG+k0Amkv0OW8xicjzI34=";
   };
 
   # there is nothing to strip in this package
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 29dc31cf1f0f..3f142d43dd4a 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -31,7 +31,10 @@ let
     emulated_hue = [
       defusedxml
     ];
-    esphome = getComponentDeps "homeassistant_hardware";
+    esphome = concatMap getComponentDeps [
+      "homeassistant_hardware"
+      "zwave_js"
+    ];
     gardena_bluetooth = getComponentDeps "husqvarna_automower_ble";
     go2rtc = [
       tqdm
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index 298d7f8ee9ca..dacc6923eb90 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -40,7 +40,6 @@ PKG_SET = "home-assistant.python3Packages"
 # following can be used to choose the correct one
 PKG_PREFERENCES = {
     "av": "av",
-    "caldav": "caldav",
     "fiblary3": "fiblary3-fork",  # https://github.com/home-assistant/core/issues/66466
     "fints": "fints",
     "HAP-python": "hap-python",
@@ -71,7 +70,6 @@ EXTRA_COMPONENT_DEPS = {
 OUR_VERSION_IS_NEWER_THAN = {
     "blinkstick": "1.2.0",
     "gps3": "0.33.3",
-    "ouman-eh-800-api": "0.5.0",
     "proxmoxer": "2.2.0",
     "py-cpuinfo": "9.0.0",
     "pybluez": "0.22",
