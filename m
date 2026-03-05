From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 1.1.6 -> 2.0.0.1
Date: Thu, 05 Mar 2026 07:56:42 +0000
Message-ID: <496810.patch.aa51e8a64bf1@nixpkgs.nixlore.dev>
In-Reply-To: <496810@nixpkgs.nixlore.dev>
References: <496810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496810/commits/aa51e8a64bf1c41bd270717e38f51027bf5a1447
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/git-hashes.json   |  18 +--
 pkgs/by-name/pi/piliplus/package.nix       |   6 +-
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 144 +++++++++------------
 pkgs/by-name/pi/piliplus/src-info.json     |   8 +-
 4 files changed, 78 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index 65575392be20..0021983d6d41 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,19 +1,19 @@
 {
   "auto_orientation": "sha256-0QOEW8+0PpBIELmzilZ8+z7ozNRxKgI0BzuBS8c1Fng=",
-  "canvas_danmaku": "sha256-C3No/hLtf/TpPJHXXfPqHjUKI1vck++UWqvkAX9EzYM=",
+  "canvas_danmaku": "sha256-XbOYi66WU6hV6Q2FnMC8HxFcY1MxAhyyJr4K+gCPEX4=",
   "chat_bottom_container": "sha256-+R1MiDMO4onCMXiJ7MJtJVAwyEJcikTyONwp+HibqA0=",
-  "extended_nested_scroll_view": "sha256-Vjv5zp5c0Xob1H8/U0+lUueLqOKo7qwusOCchdt3Z7M=",
+  "extended_nested_scroll_view": "sha256-ocjIy7gpCikoqRMqY4oGw/p9YaQ2v2clhon2pIzTXk4=",
   "file_picker": "sha256-QyK0htCnWRszAMzGebvqshpAWRI4TtSvyROCNDhkYsg=",
   "floating": "sha256-0Xd9dsXJCQ/r/8Nb16oM+M8Jdw+r4QzGmU++HpqF/v0=",
   "flutter_sortable_wrap": "sha256-Qj9Lzh+pJy+vHznGt5M3xwoJtaVtt00fxm4JJXL4bFI=",
-  "get": "sha256-/E/HFW3Ls8p5RyNqiz7hFwW/XKiyrRU5BZWRXvd2yVU=",
+  "get": "sha256-YAGxcew2mnM2c/Zc3axEf5Pnwh/fq4F8p2ZcVxvPoS8=",
   "material_design_icons_flutter": "sha256-KMwjnzJJj8nemCqUCSwYafPOwTYbtoHNenxstocJtz4=",
-  "media_kit": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
-  "media_kit_libs_android_video": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
-  "media_kit_libs_video": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
-  "media_kit_libs_windows_video": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
-  "media_kit_native_event_loop": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
-  "media_kit_video": "sha256-SazwW0/PatPtykG3WXJxDpmfYaP8emh1rKljpOZeqmQ=",
+  "media_kit": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
+  "media_kit_libs_android_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
+  "media_kit_libs_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
+  "media_kit_libs_windows_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
+  "media_kit_native_event_loop": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
+  "media_kit_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
   "super_sliver_list": "sha256-G24uRql1aIc1TDJwKqwQ72Pi4YbJybMn6lxOUySSDwk=",
   "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE=",
   "window_manager": "sha256-UAN3uOXKMfWk+G9GTHyhD2dGDojKA76mGbUR+EFc2Qo="
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index aae5315a4359..8c397ccaf964 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  flutter338,
+  flutter341,
   makeDesktopItem,
   copyDesktopItems,
   alsa-lib,
@@ -13,9 +13,9 @@
 let
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "1.1.6";
+  version = "2.0.0.1";
 in
-flutter338.buildFlutterApplication {
+flutter341.buildFlutterApplication {
   pname = "piliplus";
   inherit version;
 
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index 8c0a5df83b22..bf2bb1175b0d 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -74,11 +74,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "2fde1607386ab523f7a36bb3e7edb43bd58e6edaf2ffb29d8a6d578b297fdbbd",
+        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "4.0.9"
     },
     "args": {
       "dependency": "transitive",
@@ -235,11 +235,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "ac78098de97893812b7aff1154f29008fa2464cad9e8e7044d39bc905dad4fbc",
+        "sha256": "39ad4ca8a2876779737c60e4228b4bcd35d4352ef7e14e47514093edc012c734",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.11.0"
+      "version": "2.11.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -255,11 +255,11 @@
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "7931c90b84bc573fef103548e354258ae4c9d28d140e41961df6843c5d60d4d8",
+        "sha256": "6ae8a6435a8c6520c7077b107e77f1fb4ba7009633259a4d49a8afd8e7efc5e9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.3"
+      "version": "8.12.4"
     },
     "cached_network_image": {
       "dependency": "direct main",
@@ -296,7 +296,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "bf637fdf511418be585930c2ec882df41d0803aa",
+        "resolved-ref": "af10fe3cd4d1f7071988f4d9d13cc17616f4de30",
         "url": "https://github.com/bggRGjQaUbCoE/canvas_danmaku.git"
       },
       "source": "git",
@@ -316,11 +316,11 @@
       "dependency": "direct main",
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
     "chat_bottom_container": {
       "dependency": "direct main",
@@ -427,11 +427,11 @@
       "dependency": "direct main",
       "description": {
         "name": "cookie_jar",
-        "sha256": "a6ac027d3ed6ed756bfce8f3ff60cb479e266f3b0fdabd6242b804b6765e52de",
+        "sha256": "963da02c1ef64cb5ac20de948c9e5940aa351f1e34a12b1d327c83d85b7e8fff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.8"
+      "version": "4.0.9"
     },
     "cross_file": {
       "dependency": "transitive",
@@ -477,11 +477,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "15a7db352c8fc6a4d2bc475ba901c25b39fe7157541da4c16eacce6f8be83e49",
+        "sha256": "6f6b30cba0301e7b38f32bdc9a6bdae6f5921a55f0a1eb9450e1e6515645dbb2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.5"
+      "version": "3.1.6"
     },
     "dbus": {
       "dependency": "transitive",
@@ -517,31 +517,31 @@
       "dependency": "direct main",
       "description": {
         "name": "dio",
-        "sha256": "b9d46faecab38fc8cc286f80bc4d61a3bb5d4ac49e51ed877b4d6706efe57b25",
+        "sha256": "aff32c08f92787a557dd5c0145ac91536481831a01b4648136373cddb0e64f8c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.9.1"
+      "version": "5.9.2"
     },
     "dio_http2_adapter": {
       "dependency": "direct main",
       "description": {
         "name": "dio_http2_adapter",
-        "sha256": "b8bd5d587fd228a461711f8b82f378ccd4bf1fbf7802e7663ca60d7b5ce0e3aa",
+        "sha256": "79f3d69b155b92a786c8734bd11860390b986210d4e07cbb6a5c8c806a7187b2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.0"
+      "version": "2.7.0"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
       "description": {
         "name": "dio_web_adapter",
-        "sha256": "7586e476d70caecaf1686d21eee7247ea43ef5c345eab9e0cc3583ff13378d78",
+        "sha256": "2f9e64323a7c3c7ef69567d5c800424a11f8337b8b228bad02524c9fb3c1f340",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.1.2"
     },
     "dlna_dart": {
       "dependency": "direct main",
@@ -618,7 +618,7 @@
       "description": {
         "path": ".",
         "ref": "mod",
-        "resolved-ref": "4bb4e827628b3b7ccc88a4b98ef76a036a5a51ac",
+        "resolved-ref": "e55d90cf2a1666e6ccf63e3f5779c8c4b12c5204",
         "url": "https://github.com/bggRGjQaUbCoE/extended_nested_scroll_view.git"
       },
       "source": "git",
@@ -638,11 +638,11 @@
       "dependency": "transitive",
       "description": {
         "name": "ffi",
-        "sha256": "d07d37192dbf97461359c1518788f203b0c9102cfd2c35a716b823741219542c",
+        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.5"
+      "version": "2.2.0"
     },
     "file": {
       "dependency": "transitive",
@@ -996,7 +996,7 @@
       "description": {
         "path": ".",
         "ref": "version_4.7.2",
-        "resolved-ref": "9addd004c11e1c388bff5988ac9564e7ee5ff395",
+        "resolved-ref": "4e5dbc40d93c4deca7dfec9457598d9cc68f8f33",
         "url": "https://github.com/bggRGjQaUbCoE/getx.git"
       },
       "source": "git",
@@ -1126,11 +1126,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "492bd52f6c4fbb6ee41f781ff27765ce5f627910e1e0cbecfa3d9add5562604c",
+        "sha256": "f9881ff4998044947ec38d098bc7c8316ae1186fa786eddffdb867b9bc94dfce",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.7.2"
+      "version": "4.8.0"
     },
     "image_cropper": {
       "dependency": "direct main",
@@ -1176,11 +1176,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_android",
-        "sha256": "518a16108529fc18657a3e6dde4a043dc465d16596d20ab2abd49a4cac2e703d",
+        "sha256": "eda9b91b7e266d9041084a42d605a74937d996b87083395c5e47835916a86156",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+13"
+      "version": "0.8.13+14"
     },
     "image_picker_for_web": {
       "dependency": "transitive",
@@ -1276,11 +1276,11 @@
       "dependency": "direct main",
       "description": {
         "name": "json_annotation",
-        "sha256": "805fa86df56383000f640384b282ce0cb8431f1a7a2396de92fb66186d8c57df",
+        "sha256": "cb09e7dac6210041fad964ed7fbee004f14258b4eca4040f72d1234062ace4c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.0"
+      "version": "4.11.0"
     },
     "leak_tracker": {
       "dependency": "transitive",
@@ -1376,21 +1376,21 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
+        "sha256": "12956d0ad8390bbcc63ca2e1469c0619946ccb52809807067a7020d57e647aa6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.17"
+      "version": "0.12.18"
     },
     "material_color_utilities": {
       "dependency": "direct main",
       "description": {
         "name": "material_color_utilities",
-        "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.1"
+      "version": "0.13.0"
     },
     "material_design_icons_flutter": {
       "dependency": "direct main",
@@ -1408,8 +1408,8 @@
       "description": {
         "path": "media_kit",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.1.11"
@@ -1419,8 +1419,8 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.3.7"
@@ -1460,8 +1460,8 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.0.5"
@@ -1471,8 +1471,8 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.0.10"
@@ -1482,8 +1482,8 @@
       "description": {
         "path": "media_kit_native_event_loop",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.0.9"
@@ -1493,8 +1493,8 @@
       "description": {
         "path": "media_kit_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "ac35bc96c5560a7c9a55bc421bd4115d1e47bc70",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.2.5"
@@ -1713,11 +1713,11 @@
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "1a97266a94f7350d30ae522c0af07890c70b8e62c71e8e3920d1db4d23c057d1",
+        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.1"
+      "version": "7.0.2"
     },
     "platform": {
       "dependency": "transitive",
@@ -1763,11 +1763,11 @@
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "6323a5b0fa688b6a010df4905a56b00181479e6d10534cecfecede2aa55add61",
+        "sha256": "185ef7606574f789b40f289c233efa52e96dead518aed988e040a10737febb07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.3"
+      "version": "6.5.0"
     },
     "pretty_qr_code": {
       "dependency": "direct main",
@@ -1839,16 +1839,6 @@
       "source": "hosted",
       "version": "0.28.0"
     },
-    "safe_local_storage": {
-      "dependency": "transitive",
-      "description": {
-        "name": "safe_local_storage",
-        "sha256": "287ea1f667c0b93cdc127dccc707158e2d81ee59fba0459c31a0c7da4d09c755",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.3"
-    },
     "saver_gallery": {
       "dependency": "direct main",
       "description": {
@@ -1943,11 +1933,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sentry",
-        "sha256": "80b2a6667db8e0bb148ad70b2af242eb6aa8da9b56b56e72332a4221d93bc01d",
+        "sha256": "605ad1f6f1ae5b72018cbe8fc20f490fa3bd53e58882e5579566776030d8c8c1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.12.0"
+      "version": "9.14.0"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -1983,11 +1973,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "cbc40be9be1c5af4dab4d6e0de4d5d3729e6f3d65b89d21e1815d57705644a6f",
+        "sha256": "8374d6200ab33ac99031a852eba4c8eb2170c4bf20778b3e2c9eccb45384fb41",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.20"
+      "version": "2.4.21"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
@@ -2210,11 +2200,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
+        "sha256": "93167629bfc610f71560ab9312acdda4959de4df6fac7492c89ff0d3886f6636",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.7"
+      "version": "0.7.9"
     },
     "tray_manager": {
       "dependency": "direct main",
@@ -2256,16 +2246,6 @@
       "source": "hosted",
       "version": "0.7.0"
     },
-    "uri_parser": {
-      "dependency": "transitive",
-      "description": {
-        "name": "uri_parser",
-        "sha256": "051c62e5f693de98ca9f130ee707f8916e2266945565926be3ff20659f7853ce",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.2"
-    },
     "url_launcher": {
       "dependency": "direct main",
       "description": {
@@ -2290,11 +2270,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "cfde38aa257dae62ffe79c87fab20165dfdf6988c1d31b58ebf59b9106062aad",
+        "sha256": "580fe5dfb51671ae38191d316e027f6b76272b026370708c2d898799750a02b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.6"
+      "version": "6.4.1"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
@@ -2350,11 +2330,11 @@
       "dependency": "direct main",
       "description": {
         "name": "uuid",
-        "sha256": "a11b666489b1954e01d992f3d601b1804a33937b5a8fe677bd26b8a9f96f96e8",
+        "sha256": "1fef9e8e11e2991bb773070d4656b7bd5d850967a2456cfc83cf47925ba79489",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.2"
+      "version": "4.5.3"
     },
     "vector_graphics": {
       "dependency": "transitive",
@@ -2380,11 +2360,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "201e876b5d52753626af64b6359cd13ac6011b80728731428fd34bc840f71c9b",
+        "sha256": "5a88dd14c0954a5398af544651c7fb51b457a2a556949bfb25369b210ef73a74",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.20"
+      "version": "1.2.0"
     },
     "vector_math": {
       "dependency": "direct main",
@@ -2561,6 +2541,6 @@
   },
   "sdks": {
     "dart": ">=3.10.3 <4.0.0",
-    "flutter": "3.38.6"
+    "flutter": "3.41.3"
   }
 }
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index 01f3569c6955..6515e1df006a 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "4ac855d393d7676b02747ee2727c15ad4efc6623",
-  "revCount": 4626,
-  "commitDate": 1770453817,
-  "hash": "sha256-nHqvYy6/Oy/er2fyXaYIfExCAbkXeD4gSBSr1omuIoc="
+  "rev": "8d312d8cf10137b30cfee0ff81fae386a41a291b",
+  "revCount": 4721,
+  "commitDate": 1772595493,
+  "hash": "sha256-amH7fI1gViH4v2M0R7GDWQqCFR0cNrhIY0XcpisjXEA="
 }
