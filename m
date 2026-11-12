From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ente-auth: 4.4.25 -> 4.4.26
Date: Thu, 12 Nov 2026 12:32:11 +0000
Message-ID: <587171.patch.0c8ecb83e068@nixpkgs.nixlore.dev>
In-Reply-To: <587171@nixpkgs.nixlore.dev>
References: <587171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587171/commits/0c8ecb83e068650ca9011ffc7d6dd2b44559d987
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/git-hashes.json   |   8 +-
 pkgs/by-name/en/ente-auth/package.nix       |   8 +-
 pkgs/by-name/en/ente-auth/pubspec.lock.json | 421 ++++----------------
 3 files changed, 82 insertions(+), 355 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/git-hashes.json b/pkgs/by-name/en/ente-auth/git-hashes.json
index c072257ca0f5..8e72acf64fc3 100644
--- a/pkgs/by-name/en/ente-auth/git-hashes.json
+++ b/pkgs/by-name/en/ente-auth/git-hashes.json
@@ -1,20 +1,14 @@
 {
-  "battery_info": "sha256-At1kO01ROFxIUrB+KtoHD/bfmywGNLsKqZ6focA9EkY=",
   "computer": "sha256-UkoNcZOsrKiw52zUUjTAZZLyf7w9jInOK8aqZK2ikUo=",
   "ente_crypto_dart": "sha256-thlqvz5objVPU0Tp5burRV7ZuXgq8Mya5Fpq0A3Hi+U=",
   "ffmpeg_kit_flutter": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
   "ffmpeg_kit_flutter_platform_interface": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
   "flutter_cache_manager": "sha256-4sMjeSMOsEicIVLdY+evnl0HbvMcm4PLG8JL4e4yxBE=",
   "flutter_sodium": "sha256-9pUdU+LQLFk1r3KZN/01LwaW/RHiq79Xp5NiYrauufs=",
-  "media_extension": "sha256-+O3mw8/etd8jb657dq+xmvRSLr7oWPovJ/FehhgDDxc=",
-  "mobile_ocr": "sha256-fNodfjoGWwXbzubi3PfRKf0Z4EuHZN4FiV2nhKDFpRM=",
-  "motion_sensors": "sha256-UzYcDQ1iSzOEjCwsCmMm9lttVij0q9UKcBN3pmU4+3s=",
+  "mobile_ocr": "sha256-EN0d4ra9h5OQVRM9ob05wYG40tDkjfYZOqzBLwT1lNE=",
   "motionphoto": "sha256-uIL8M/xvEVCb5hCfdHpjjEcZL9M8Ogmzy+ri3x2fikM=",
   "move_to_background": "sha256-cLH3vUrPmEtYKlfn2hi6Wl4JQG4dt9aEyTmVCj7zBe0=",
-  "open_mail_app": "sha256-NFHCiTjkjg7/ostCPSmxt9gubo8r/lWD9myFQavqvMk=",
-  "panorama": "sha256-t/Uxh9Z7z02JSfvv78YxVpm4Vst3pnXSsC6L2YpRMzU=",
   "pretty_qr_code": "sha256-JaPsH157Sb4z9QR5kDxoh7BwOjG+nNvp3tVzHT/QTno=",
   "receive_sharing_intent": "sha256-8D5ZENARPZ7FGrdIErxOoV3Ao35/XoQ2tleegI42ZUY=",
-  "video_editor": "sha256-ZC+W26HVD5oqS2wq4zU/xo9MyjONHBZuvb9O+A1rTLY=",
   "video_player_avfoundation": "sha256-HqZyhoqzBkF9Fq112xBBB0GJ03VbR3kFmldlGAol4Mw="
 }
diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index ace613fca0c4..d5f3264dcca2 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flutter338,
+  flutter347,
   fetchFromGitHub,
   libayatana-appindicator,
   libsodium,
@@ -15,16 +15,16 @@ let
   simple-icons = fetchFromGitHub (lib.importJSON ./simple-icons.json);
   desktopId = "io.ente.auth";
 in
-flutter338.buildFlutterApplication rec {
+flutter347.buildFlutterApplication rec {
   pname = "ente-auth";
-  version = "4.4.25";
+  version = "4.4.26";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
     tag = "auth-v${version}";
-    hash = "sha256-zOZg4RW7T3v/QS075KWEEdmT2+2xcMa1BlSM4In75uM=";
+    hash = "sha256-gxiOXkjKL7LpOH+p+ZXPCW0931VcykdNX/0mrAkY+OU=";
   };
 
   sourceRoot = "${src.name}/mobile";
diff --git a/pkgs/by-name/en/ente-auth/pubspec.lock.json b/pkgs/by-name/en/ente-auth/pubspec.lock.json
index 4a8ec32d98f5..e43c6b649ea6 100644
--- a/pkgs/by-name/en/ente-auth/pubspec.lock.json
+++ b/pkgs/by-name/en/ente-auth/pubspec.lock.json
@@ -50,16 +50,6 @@
       "source": "hosted",
       "version": "5.3.0"
     },
-    "animated_stack_widget": {
-      "dependency": "transitive",
-      "description": {
-        "name": "animated_stack_widget",
-        "sha256": "ce4788dd158768c9d4388354b6fb72600b78e041a37afc4c279c63ecafcb9408",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.0.4"
-    },
     "ansicolor": {
       "dependency": "transitive",
       "description": {
@@ -190,17 +180,6 @@
       "source": "hosted",
       "version": "2.1.3"
     },
-    "battery_info": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "95c7a9f0400b968b3bfdc98c8c10a07fb4a62ea2",
-        "resolved-ref": "95c7a9f0400b968b3bfdc98c8c10a07fb4a62ea2",
-        "url": "https://github.com/ente/battery_info"
-      },
-      "source": "git",
-      "version": "1.1.1"
-    },
     "bidi": {
       "dependency": "transitive",
       "description": {
@@ -311,36 +290,6 @@
       "source": "hosted",
       "version": "8.12.6"
     },
-    "cached_network_image": {
-      "dependency": "transitive",
-      "description": {
-        "name": "cached_network_image",
-        "sha256": "7c1183e361e5c8b0a0f21a28401eecdbde252441106a9816400dd4c2b2424916",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.4.1"
-    },
-    "cached_network_image_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "cached_network_image_platform_interface",
-        "sha256": "35814b016e37fbdc91f7ae18c8caf49ba5c88501813f73ce8a07027a395e2829",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.1.1"
-    },
-    "cached_network_image_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "cached_network_image_web",
-        "sha256": "980842f4e8e2535b8dbd3d5ca0b1f0ba66bf61d14cc3a17a9b4788a3685ba062",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.3.1"
-    },
     "camera": {
       "dependency": "transitive",
       "description": {
@@ -395,11 +344,11 @@
       "dependency": "transitive",
       "description": {
         "name": "characters",
-        "sha256": "f71061c654a3380576a52b451dd5532377954cf9dbd272a78fc8479606670803",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.4.1"
     },
     "charcode": {
       "dependency": "transitive",
@@ -606,11 +555,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cupertino_http",
-        "sha256": "82cbec60c90bf785a047a9525688b6dacac444e177e1d5a5876963d3c50369e8",
+        "sha256": "d57188b07349a373bec9a78997a80c00e1de08dab0fe454b3f86c84661ac457c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.0"
+      "version": "3.1.0"
     },
     "cupertino_icons": {
       "dependency": "transitive",
@@ -632,6 +581,16 @@
       "source": "hosted",
       "version": "1.2.0"
     },
+    "dart_polylabel2": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_polylabel2",
+        "sha256": "7eeab15ce72894e4bdba6a8765712231fc81be0bd95247de4ad9966abc57adc6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
@@ -773,7 +732,16 @@
       "source": "git",
       "version": "1.0.0"
     },
-    "ente_photos_rust": {
+    "ente_locker_frb": {
+      "dependency": "transitive",
+      "description": {
+        "path": "apps/locker/rust_builder",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.0.1"
+    },
+    "ente_photos_frb": {
       "dependency": "transitive",
       "description": {
         "path": "apps/photos/rust_builder",
@@ -806,11 +774,11 @@
       "dependency": "transitive",
       "description": {
         "name": "exif_reader",
-        "sha256": "8491a1733f31b5b0c49d05e3fd2690538f1906b52f156d9d1fe7fad9d76bcced",
+        "sha256": "bdb0f14e6550eea85059513354e7feda2267ba3a0e108356aa283a71038ac535",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.2.0"
     },
     "expandable": {
       "dependency": "transitive",
@@ -822,16 +790,6 @@
       "source": "hosted",
       "version": "5.0.1"
     },
-    "expansion_tile_card": {
-      "dependency": "transitive",
-      "description": {
-        "name": "expansion_tile_card",
-        "sha256": "27ce4cb518f00e21d0f2309aaa6462b26b148e93cee2029a73088cecf42b1eb0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0"
-    },
     "extended_image": {
       "dependency": "transitive",
       "description": {
@@ -892,16 +850,6 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "ffigen": {
-      "dependency": "transitive",
-      "description": {
-        "name": "ffigen",
-        "sha256": "10cb41647d73e0204f8d35138a3f20eb52418cce96599ad49167b1111e59a557",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "13.0.0"
-    },
     "ffmpeg_kit_flutter": {
       "dependency": "transitive",
       "description": {
@@ -948,11 +896,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_picker",
-        "sha256": "57d9a1dd5063f85fa3107fb42d1faffda52fdc948cefd5fe5ea85267a5fc7343",
+        "sha256": "29cc1fdb20613876cc7afc529738c1c0f11a9ca159b010edad0c566ac330847e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.3.10"
+      "version": "11.0.3"
     },
     "file_saver": {
       "dependency": "transitive",
@@ -1071,16 +1019,6 @@
       "source": "hosted",
       "version": "0.2.4"
     },
-    "flutter_cube": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_cube",
-        "sha256": "71cf679a251166eb97f86751c56582b09abdbf859485fbf60524948813914c3b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.1"
-    },
     "flutter_displaymode": {
       "dependency": "transitive",
       "description": {
@@ -1107,16 +1045,6 @@
       "source": "hosted",
       "version": "3.0.5"
     },
-    "flutter_email_sender": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_email_sender",
-        "sha256": "d39eb5e91358fc19ec4050da69accec21f9d5b2b6bcf188aa246327b6ca2352c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.0.0"
-    },
     "flutter_image_compress": {
       "dependency": "transitive",
       "description": {
@@ -1327,31 +1255,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_map",
-        "sha256": "2ecb34619a4be19df6f40c2f8dce1591675b4eff7a6857bd8f533706977385da",
+        "sha256": "ce1debbb29cade61964334b2a19c7c76e5bb2ef7dacf126c6424ee44036232f8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.2"
-    },
-    "flutter_map_marker_cluster": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_map_marker_cluster",
-        "sha256": "2c1fb4d7a2105c4bbeb89be215320507f4b71b2036df4341fab9d2aa677d3ae9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.4.0"
-    },
-    "flutter_map_marker_popup": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_map_marker_popup",
-        "sha256": "a7540538114b5d1627ab67b498273d66bc36090385412ae49ef215af4a2861c5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.0.0"
+      "version": "8.3.1"
     },
     "flutter_native_splash": {
       "dependency": "transitive",
@@ -1394,14 +1302,14 @@
       "version": "9.0.0"
     },
     "flutter_secure_storage_linux": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "flutter_secure_storage_linux",
-        "sha256": "be76c1d24a97d0b98f8b54bce6b481a380a6590df992d0098f868ad54dc8f688",
+        "sha256": "4d91bfc23047422cbcd73ac684bc169859ee766482517c22172c86596bf1464b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.3"
+      "version": "1.2.1"
     },
     "flutter_secure_storage_macos": {
       "dependency": "transitive",
@@ -1682,16 +1590,6 @@
       "source": "hosted",
       "version": "0.15.6"
     },
-    "html_unescape": {
-      "dependency": "transitive",
-      "description": {
-        "name": "html_unescape",
-        "sha256": "15362d7a18f19d7b742ef8dcb811f5fd2a2df98db9f80ea393c075189e0b61e3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.0"
-    },
     "http": {
       "dependency": "transitive",
       "description": {
@@ -1776,21 +1674,21 @@
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase",
-        "sha256": "11a40f148eeb4f681a0572003e2b33432e110c90c1bbb4f9ef83b81ec0c4f737",
+        "sha256": "0e9510b80b0074e89ab0a8e0fc901439b779dc9ae575ab8d419253c6e1627716",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.1"
+      "version": "3.3.0"
     },
     "in_app_purchase_android": {
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase_android",
-        "sha256": "518b48a385dfc1aa278080472969c6cee0c3d41ef8b9511b0071dd015473ecf1",
+        "sha256": "b8af1b6f0e57076b5da5ede71e3af2d727017c0416ad2a41017c6ed2b102381d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.0+11"
+      "version": "0.5.0"
     },
     "in_app_purchase_platform_interface": {
       "dependency": "transitive",
@@ -1806,11 +1704,11 @@
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase_storekit",
-        "sha256": "6ce1361278cacc0481508989ba419b2c9f46a2b0dc54b3fe54f5ee63c2718fef",
+        "sha256": "9602e249a0e30351f047d5715957f27709ed7b42f631fba8941dcad51489932a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.22+1"
+      "version": "0.4.11+1"
     },
     "integration_test": {
       "dependency": "transitive",
@@ -1822,11 +1720,11 @@
       "dependency": "transitive",
       "description": {
         "name": "intl",
-        "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
+        "sha256": "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.20.2"
+      "version": "0.20.3"
     },
     "io": {
       "dependency": "transitive",
@@ -2058,16 +1956,6 @@
       "source": "hosted",
       "version": "2.0.1"
     },
-    "logger": {
-      "dependency": "transitive",
-      "description": {
-        "name": "logger",
-        "sha256": "25aee487596a6257655a1e091ec2ae66bc30e7af663592cc3a27e6591e05035c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.7.0"
-    },
     "logging": {
       "dependency": "transitive",
       "description": {
@@ -2088,46 +1976,25 @@
       "source": "hosted",
       "version": "3.3.1"
     },
-    "maps_launcher": {
-      "dependency": "transitive",
-      "description": {
-        "name": "maps_launcher",
-        "sha256": "dac4c609720211fa6336b5903d917fe45e545c6b5665978efc3db2a3f436b1ae",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0+1"
-    },
     "matcher": {
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
+        "sha256": "31bd099b47c10cd1aeb55146a2d46ce0277630ecef3f7dae54ad7873f36696cd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.17"
+      "version": "0.12.20"
     },
     "material_color_utilities": {
       "dependency": "transitive",
       "description": {
         "name": "material_color_utilities",
-        "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.1"
-    },
-    "media_extension": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "7dfca297926ad113780e8151d58262bf5f8c8e9c",
-        "resolved-ref": "7dfca297926ad113780e8151d58262bf5f8c8e9c",
-        "url": "https://github.com/ente/media_extension.git"
-      },
-      "source": "git",
-      "version": "1.0.2"
+      "version": "0.13.0"
     },
     "media_kit": {
       "dependency": "transitive",
@@ -2233,11 +2100,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394",
+        "sha256": "c82594181e3312f3d0695fc95aaaf7758d75b8d4ae2bbecf223b9fd5109a059d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.17.0"
+      "version": "1.18.3"
     },
     "mgrs_dart": {
       "dependency": "transitive",
@@ -2273,8 +2140,8 @@
       "dependency": "transitive",
       "description": {
         "path": ".",
-        "ref": "37aee4c4ff77c59a4ab46e272e31a53a035f628e",
-        "resolved-ref": "37aee4c4ff77c59a4ab46e272e31a53a035f628e",
+        "ref": "0c68f88f20607cfcb10286422860350ccb024acd",
+        "resolved-ref": "0c68f88f20607cfcb10286422860350ccb024acd",
         "url": "https://github.com/ente/mobile_ocr"
       },
       "source": "git",
@@ -2300,17 +2167,6 @@
       "source": "hosted",
       "version": "3.0.0"
     },
-    "motion_sensors": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": ".",
-        "ref": "4b11d59f4bda152627f701070272f657f8358e67",
-        "resolved-ref": "4b11d59f4bda152627f701070272f657f8358e67",
-        "url": "https://github.com/deckerst/aves_panorama_motion_sensors.git"
-      },
-      "source": "git",
-      "version": "0.1.0"
-    },
     "motionphoto": {
       "dependency": "transitive",
       "description": {
@@ -2367,11 +2223,21 @@
       "dependency": "transitive",
       "description": {
         "name": "native_dio_adapter",
-        "sha256": "9bbfa5221fd287eb063962bbe6534290e5f87933e576fac210149fb80253b89a",
+        "sha256": "89a84d8936a108c206e481b8da090422abb1351febac4956cd4a8113627ebb5e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.1"
+      "version": "1.6.0"
+    },
+    "native_toolchain_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_c",
+        "sha256": "f9c168717100ae6d9fee9ffb0be379bf1f8b26b0f6bcbd4fdddcd931993a6a72",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.19.2"
     },
     "native_video_player": {
       "dependency": "transitive",
@@ -2417,21 +2283,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "6cb691c686fa2838c6deb34980d426145c2a5d537491cb83d463c33cdbc726ed",
+        "sha256": "b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.1"
-    },
-    "octo_image": {
-      "dependency": "transitive",
-      "description": {
-        "name": "octo_image",
-        "sha256": "34faa6639a78c7e3cbe79be6f9f96535867e879748ade7d17c9b1ae7536293bd",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.0"
+      "version": "9.5.0"
     },
     "open_file": {
       "dependency": "transitive",
@@ -2513,17 +2369,6 @@
       "source": "hosted",
       "version": "0.0.3"
     },
-    "open_mail_app": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "13c0244db82b386ad1a53b2451bdfda8d2687cb6",
-        "resolved-ref": "13c0244db82b386ad1a53b2451bdfda8d2687cb6",
-        "url": "https://github.com/ente/open-mail-app-flutter.git"
-      },
-      "source": "git",
-      "version": "0.4.4"
-    },
     "otp": {
       "dependency": "transitive",
       "description": {
@@ -2564,17 +2409,6 @@
       "source": "hosted",
       "version": "3.2.1"
     },
-    "panorama": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "d7bf958d045ce5c06080aaa39074546f46f064d1",
-        "resolved-ref": "d7bf958d045ce5c06080aaa39074546f46f064d1",
-        "url": "https://github.com/ente/panorama_blur.git"
-      },
-      "source": "git",
-      "version": "0.4.1"
-    },
     "password_strength": {
       "dependency": "transitive",
       "description": {
@@ -2765,16 +2599,6 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "photo_view": {
-      "dependency": "transitive",
-      "description": {
-        "name": "photo_view",
-        "sha256": "1fc3d970a91295fbd1364296575f854c9863f225505c28c46e0a03e48960c75e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.15.0"
-    },
     "pinput": {
       "dependency": "transitive",
       "description": {
@@ -2815,16 +2639,6 @@
       "source": "hosted",
       "version": "3.9.1"
     },
-    "polylabel": {
-      "dependency": "transitive",
-      "description": {
-        "name": "polylabel",
-        "sha256": "41b9099afb2aa6c1730bdd8a0fab1400d287694ec7615dd8516935fa3144214b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.1"
-    },
     "pool": {
       "dependency": "transitive",
       "description": {
@@ -2960,11 +2774,11 @@
       "dependency": "transitive",
       "description": {
         "name": "random_access_source",
-        "sha256": "2cb3578e3027d6f7e44a66ec9bf72f5e0b73e9c0e62f4768977a0ed962d08be7",
+        "sha256": "0d33a16014f72da17adfb44fdafe8976b45d51a22a192d2fe832d1c1da2bee34",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.1"
+      "version": "4.3.1"
     },
     "receive_sharing_intent": {
       "dependency": "transitive",
@@ -3403,16 +3217,6 @@
       "source": "hosted",
       "version": "2.4.2"
     },
-    "sqflite_migration": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite_migration",
-        "sha256": "8134886ceaa738c0b7a014cf6115817d6abb0598a7435b18815c25c0d5cffdd0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.3.0"
-    },
     "sqflite_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -3553,16 +3357,6 @@
       "source": "hosted",
       "version": "3.4.0"
     },
-    "system_info_plus": {
-      "dependency": "transitive",
-      "description": {
-        "name": "system_info_plus",
-        "sha256": "df94187e95527f9cb459e6a9f6e0b1ea20c157d8029bc233de34b3c1e17e1c48",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.0.6"
-    },
     "term_glyph": {
       "dependency": "transitive",
       "description": {
@@ -3577,51 +3371,31 @@
       "dependency": "transitive",
       "description": {
         "name": "test",
-        "sha256": "75906bf273541b676716d1ca7627a17e4c4070a3a16272b7a3dc7da3b9f3f6b7",
+        "sha256": "ca578dc12bb8b2f40b67b7d3bd2fac4f31c01a6ff7130a14e2597b919934507f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.26.3"
+      "version": "1.31.1"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
+        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.7"
+      "version": "0.7.12"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "0cc24b5ff94b38d2ae73e1eb43cc302b77964fbf67abad1e296025b78deb53d0",
+        "sha256": "d2e98ec12998368dc59ddd47ab709f2cd55acd6b66dc7db764455a44082f4bc5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.12"
-    },
-    "thermal": {
-      "dependency": "transitive",
-      "description": {
-        "name": "thermal",
-        "sha256": "c6275ebc609e75f1bbbfc354d56d6c559a0c6045a06a8e8c3939c03306a07e18",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.11"
-    },
-    "timeago": {
-      "dependency": "transitive",
-      "description": {
-        "name": "timeago",
-        "sha256": "b05159406a97e1cbb2b9ee4faa9fb096fe0e2dfcd8b08fcd2a00553450d3422e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.7.1"
+      "version": "0.6.18"
     },
     "timezone": {
       "dependency": "transitive",
@@ -3633,16 +3407,6 @@
       "source": "hosted",
       "version": "0.10.1"
     },
-    "transparent_image": {
-      "dependency": "transitive",
-      "description": {
-        "name": "transparent_image",
-        "sha256": "e8991d955a2094e197ca24c645efec2faf4285772a4746126ca12875e54ca02f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.1"
-    },
     "tray_manager": {
       "dependency": "transitive",
       "description": {
@@ -3677,11 +3441,11 @@
       "dependency": "transitive",
       "description": {
         "name": "ua_client_hints",
-        "sha256": "1b8759a46bfeab355252881df27f2604c01bded86aa2b578869fb1b638b23118",
+        "sha256": "de6a9a4d1c81724577ee95fc6fccd69a1714c03ceb2246c7899f91961208c2b2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.1"
+      "version": "1.5.0"
     },
     "unicode": {
       "dependency": "transitive",
@@ -3847,22 +3611,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "f36f9f3be64c6198714492bb455c11056e33e2f85d9a0b676a48301e44fdcf47",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
-    },
-    "video_editor": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "1eeb18e2b1ce36bd8ca70178c0d4b485e9982257",
-        "resolved-ref": "1eeb18e2b1ce36bd8ca70178c0d4b485e9982257",
-        "url": "https://github.com/ente/video_editor_fork.git"
-      },
-      "source": "git",
-      "version": "3.0.0"
+      "version": "2.4.2"
     },
     "video_player": {
       "dependency": "transitive",
@@ -3915,16 +3668,6 @@
       "source": "hosted",
       "version": "2.4.0"
     },
-    "video_thumbnail": {
-      "dependency": "transitive",
-      "description": {
-        "name": "video_thumbnail",
-        "sha256": "181a0c205b353918954a881f53a3441476b9e301641688a581e0c13f00dc588b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.6"
-    },
     "visibility_detector": {
       "dependency": "transitive",
       "description": {
@@ -4175,16 +3918,6 @@
       "source": "hosted",
       "version": "3.1.3"
     },
-    "yaml_edit": {
-      "dependency": "transitive",
-      "description": {
-        "name": "yaml_edit",
-        "sha256": "07c9e63ba42519745182b88ca12264a7ba2484d8239958778dfe4d44fe760488",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.4"
-    },
     "zxing2": {
       "dependency": "transitive",
       "description": {
@@ -4197,7 +3930,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.10.3 <4.0.0",
-    "flutter": ">=3.38.4"
+    "dart": ">=3.11.0-0 <4.0.0",
+    "flutter": ">=3.44.0"
   }
 }
