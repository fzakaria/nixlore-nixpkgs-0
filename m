From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recon: 0.13.1-beta -> 1.1.3
Date: Wed, 18 Nov 2026 15:35:07 +0000
Message-ID: <589962.patch.cd9ff56460ee@nixpkgs.nixlore.dev>
In-Reply-To: <589962@nixpkgs.nixlore.dev>
References: <589962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589962/commits/cd9ff56460eebeb4f053bc2ff6bbc86898d153f7
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon/package.nix       |   4 +-
 pkgs/by-name/re/recon/pubspec.lock.json | 390 +++++++++++++++---------
 2 files changed, 252 insertions(+), 142 deletions(-)

diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index 63b796d7b57d..3b75c1eb958b 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -9,13 +9,13 @@
 
 flutter347.buildFlutterApplication (finalAttrs: {
   pname = "recon";
-  version = "0.13.1-beta";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "Nutcake";
     repo = "Recon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6bNqfdAYfiWEsbS5cIOui4Xacl/qcXv9BAfA7smcins=";
+    hash = "sha256-smXV3F8+WzjWXx6KMUS4IhNH6sluCCEQIOkB3eysbPQ=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/re/recon/pubspec.lock.json b/pkgs/by-name/re/recon/pubspec.lock.json
index a4d62d07cb68..1e8bb1ae643a 100644
--- a/pkgs/by-name/re/recon/pubspec.lock.json
+++ b/pkgs/by-name/re/recon/pubspec.lock.json
@@ -4,21 +4,21 @@
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "537bce9a43bc6fc08670cb68498251acc6eb9134b86a391b43e1f7c863588388",
+        "sha256": "e7e02f9bab7e014e5b47e4cef135a8f5c66f5c14fd90986e415e758f6a1762e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.1.6"
     },
     "archive": {
       "dependency": "transitive",
       "description": {
         "name": "archive",
-        "sha256": "6c5bcd986e06b94e3c40244af471750840a3d2341d1f9763a1100a14add517b4",
+        "sha256": "2fda90592c0afd219c5e285618a98da835cd10df38372666093d25dfe457a2d0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.7.1"
     },
     "args": {
       "dependency": "transitive",
@@ -54,11 +54,11 @@
       "dependency": "direct main",
       "description": {
         "name": "background_downloader",
-        "sha256": "ae55e127f87397b372578fc9474568b879fa78326103c342e00160558d08e527",
+        "sha256": "7c5c1d65a9778282229bfc90f41536074bd4921c775608b260a5b6bf129513e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.9"
+      "version": "9.6.6"
     },
     "boolean_selector": {
       "dependency": "transitive",
@@ -70,6 +70,16 @@
       "source": "hosted",
       "version": "2.1.2"
     },
+    "bson": {
+      "dependency": "direct main",
+      "description": {
+        "name": "bson",
+        "sha256": "6e322cdf827db905ca48b018deed1804934840bce8ff6b3c2f5b2f81f99d8344",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.8"
+    },
     "cached_network_image": {
       "dependency": "direct main",
       "description": {
@@ -104,51 +114,51 @@
       "dependency": "direct main",
       "description": {
         "name": "camera",
-        "sha256": "3f30ca0ff376f91534f23afa2a7aea06ebb6c889fd9e260642437b37e3d9f753",
+        "sha256": "4a0863bc142f6fbfdca19161205574fd8a8f00d4753b48d214c4dfbdcc534c51",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.1"
+      "version": "0.12.2"
     },
     "camera_android_camerax": {
       "dependency": "transitive",
       "description": {
         "name": "camera_android_camerax",
-        "sha256": "47645ffd20c597cb0edab4de20f3c89447b7eca90425ee13683b746275b18e2b",
+        "sha256": "b5e0a2a8e63f2788139379926a9abc3a64eed5e309c1384e5db25b74f15b7307",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.5+1"
+      "version": "0.7.6+1"
     },
     "camera_avfoundation": {
       "dependency": "transitive",
       "description": {
         "name": "camera_avfoundation",
-        "sha256": "e409a731fad3fca10daa9567cf981720398659e6390f871a4e0f576058ff8940",
+        "sha256": "971f7b4938ae761797dd667c078af92f1b6a1bb7760774c0cbcf9c9d4a14bdf1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.10.3+1"
+      "version": "0.11.1"
     },
     "camera_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "camera_platform_interface",
-        "sha256": "9365babc7488a9e93d0ed6dcccd917619fb12ea6f9e601519e1191d4890ee2fe",
+        "sha256": "b3083b183ef1daa408d5f0c98c8c7ac0325b490695fb4557ff4210fcf04c5984",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.14.0"
+      "version": "2.15.0"
     },
     "camera_web": {
       "dependency": "transitive",
       "description": {
         "name": "camera_web",
-        "sha256": "5aecf1ac4dd4a949c5a7820e590020acb2bc35425384ab87a030e1739bfe12e2",
+        "sha256": "54183db5a296cf29478dd150d7685b761f9e8eeb4a11114bcbc2792adea7cb3b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.5+6"
+      "version": "0.3.6"
     },
     "characters": {
       "dependency": "transitive",
@@ -164,21 +174,21 @@
       "dependency": "transitive",
       "description": {
         "name": "clock",
-        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
+        "sha256": "e51d50bca3217c9a9fa2b41a30e4a38971133f5f9ec7a3d57bae095007f1d28e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.3"
     },
     "code_assets": {
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
+        "sha256": "1ef22a0be3af9370bd9481ac76db114db92bfe75d5ca2b2d7bc911764478a4d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "2.2.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -200,6 +210,26 @@
       "source": "hosted",
       "version": "3.0.0"
     },
+    "connectivity_plus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "connectivity_plus",
+        "sha256": "d7749fd36d8b404a4935612b94eca7c3ce3705377ab678e24ff2a4301436f741",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.3.2"
+    },
+    "connectivity_plus_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "connectivity_plus_platform_interface",
+        "sha256": "3c09627c536d22fd24691a905cdd8b14520de69da52c7a97499c8be5284a32ed",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
     "cross_file": {
       "dependency": "transitive",
       "description": {
@@ -214,11 +244,11 @@
       "dependency": "direct main",
       "description": {
         "name": "crypto",
-        "sha256": "c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf",
+        "sha256": "e3626ae6270383c9e3a549f34c9e4cd26c09ae6a9adaab2bf4737a00340efdc4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.7"
+      "version": "3.0.8"
     },
     "csslib": {
       "dependency": "transitive",
@@ -230,25 +260,55 @@
       "source": "hosted",
       "version": "1.0.2"
     },
+    "cupertino_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "cupertino_ui",
+        "sha256": "369e39a1c5c030a6212589c3da1809920b1c2cfade7b02aade7695bfa4b88c3a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.6"
+    },
+    "dart_lz4": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dart_lz4",
+        "sha256": "cf6ee757b352f616013f6dc3db7951cdd72cb07ae6462d339882fbcd8a4f2291",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "a48d5da28e89bd02196e80d81ed8d7954923d00a0f4a68cc20b575038f023383",
+        "sha256": "f7db8504e715b835f5ebe5fe74604ccd961d504c73389a5d8e81bafc2e2f3612",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.8.0"
+    },
+    "decimal": {
+      "dependency": "transitive",
+      "description": {
+        "name": "decimal",
+        "sha256": "2c3c8b74f2948066d3f42585477aec9cfc48fefd7a723a4d4274a6c71a5c0df7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.15"
+      "version": "3.2.6"
     },
     "dynamic_color": {
       "dependency": "direct main",
       "description": {
         "name": "dynamic_color",
-        "sha256": "4aeb76de323e8eb660bab5557d826ad7ebbf1434a598f0c6aa8a11a9696a6757",
+        "sha256": "869b3bce0100eb519768ecd71c0111f0b5ea679f5f62e1f59c49d80067e730c5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.9.0"
+      "version": "2.1.0"
     },
     "easy_localization": {
       "dependency": "direct main",
@@ -314,51 +374,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
+        "sha256": "079dc46b753abbddb7f77cd87e6ed9ecc62902580707514568321bdf8e050a86",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.1.0"
+      "version": "13.3.3"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "3df1dc8e881de9ffd3953c9e482ac5d6e1ffe1e7f7b231b5695543e251ab7918",
+        "sha256": "b7d3a6bd26a18c503d29070fc2d7b26fbfe918d08a6bcd984b6e806ff5ad923f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.5.1"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "sha256": "9215ee8c672508cdd9a325202669f849e1baac883658626b3abed5d7777e6a4b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.0.4"
     },
     "file_picker_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_platform_interface",
-        "sha256": "bbdc085a6f168e63f147e9ce8988f79fa0800a58e7f25a48f762c60837107ba5",
+        "sha256": "336e7168306834a2b68e6168ed768e00d3fabeac23154d5793e277ca9f97cf20",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "4.2.0"
     },
     "file_picker_web": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_web",
-        "sha256": "8d69eb18de3c028a49276d6ca317028a1f39fa17c3ec312e132bac8659c8775e",
+        "sha256": "50749a6da2984fc29609e102ad4d80fd1d07e6895150f8e4922086167d9d45d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.1"
+      "version": "4.2.1"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -374,11 +434,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_macos",
-        "sha256": "d57c62362766b5e7ae739448650b66c6aab7a68ba7ecc65e04018652645ae0f4",
+        "sha256": "d785431f1910aac8a50e5c492cae912320158030a88703c67b9ef7f1f96fd7ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.5+1"
+      "version": "0.9.5+2"
     },
     "file_selector_platform_interface": {
       "dependency": "transitive",
@@ -420,11 +480,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_cache_manager",
-        "sha256": "f94fc6f5480977e3eb7b622ed488f671ba96c971bd0e274e6bd0f0ba9b044816",
+        "sha256": "a42024cf8bbb7e1f4d2875301660f62543601a4c3b20119ea9a683e4d191d0f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.5"
+      "version": "3.5.0"
     },
     "flutter_cube": {
       "dependency": "direct main",
@@ -450,21 +510,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_local_notifications",
-        "sha256": "357be7ff996dc272e2037c69c1bdd5d1bd21172219d55f8bd2e11aeea602e6d3",
+        "sha256": "fd5fc8966a8b34337ac182dc394f3506139b69d8138d4e9e174a13d6468adcd4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "22.3.1"
+      "version": "22.3.3"
     },
     "flutter_local_notifications_linux": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_linux",
-        "sha256": "9ca97e63776f29ab1b955725c09999fc2c150523269db150c39274f2a43c5a8b",
+        "sha256": "3b89a4bf095fa5f8a99beeabf982c5bd506c3ad25e7b9e61da945e994dc5b615",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.1"
+      "version": "8.0.2"
     },
     "flutter_local_notifications_platform_interface": {
       "dependency": "transitive",
@@ -526,21 +586,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "fe638107c5f69119156ada2db5a57734385fac3f64430bd7252a00d3ead2ca4b",
+        "sha256": "d4e1fb6b2cb524868929e78dc0282fa000554b22060fb53789dc481c9fc95bb8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.3.4"
+      "version": "11.2.0"
     },
     "flutter_secure_storage_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_darwin",
-        "sha256": "82329fa5cdf343773b1b6897dea959105a29f092454259edff92f9f6637e8149",
+        "sha256": "a031ceac9b070e62ef183cd7f7d1a8798ebde402d5049f0fe6eb3a51bd797a21",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.2"
+      "version": "0.4.3"
     },
     "flutter_secure_storage_linux": {
       "dependency": "transitive",
@@ -618,11 +678,11 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.2.0"
     },
     "html": {
       "dependency": "direct main",
@@ -655,14 +715,14 @@
       "version": "4.1.2"
     },
     "image": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "a1e7f4951e538a568e14b856702afc9ae1d2f4b202daced8d22c1b9cd211ce89",
+        "sha256": "bc13f61f0f5cb77936e78ae5dae3800f442718dac5d2bc4654f03c239230ed0c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.1"
+      "version": "4.13.1"
     },
     "image_picker": {
       "dependency": "direct main",
@@ -698,11 +758,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_ios",
-        "sha256": "4fb88d4350ffc208c2a09fc321db1f80282688716b8cfe10c8c80acc5ae8934a",
+        "sha256": "f4e5650a81b268af3886bc789216ff6d56bdfa79934f93f1a5a8a303b8f60f77",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+10"
+      "version": "0.8.13+15"
     },
     "image_picker_linux": {
       "dependency": "transitive",
@@ -748,21 +808,21 @@
       "dependency": "direct main",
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
     "jni": {
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d",
+        "sha256": "2e91e6087291affd10b31b6c872f3e3ac7dc5d93b51b5ba485d930c8f08bde6c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.0"
+      "version": "1.1.2"
     },
     "jni_flutter": {
       "dependency": "transitive",
@@ -864,6 +924,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "listen": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen",
+        "sha256": "47501a08016a43fcad79252439d723f50f14f88fa7bfd8a177e0a417e5c9e1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "logging": {
       "dependency": "direct main",
       "description": {
@@ -878,11 +948,11 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861",
+        "sha256": "31bd099b47c10cd1aeb55146a2d46ce0277630ecef3f7dae54ad7873f36696cd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.19"
+      "version": "0.12.20"
     },
     "material_color_utilities": {
       "dependency": "transitive",
@@ -894,6 +964,16 @@
       "source": "hosted",
       "version": "0.13.0"
     },
+    "material_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "material_ui",
+        "sha256": "474c135fd46b56ff1d35ca982155e8863d28fbc6464d1192acf4ee53a738680e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.11.0"
+    },
     "media_kit": {
       "dependency": "transitive",
       "description": {
@@ -928,11 +1008,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "1741988757a65eb6b36abe716829688cf01910bbf91c34354ff7ec1c3de2b349",
+        "sha256": "307249ce4ff29d58a18e97f6345f539382eb9c9c29ecda628900f31de0443dd9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.18.0"
+      "version": "1.19.0"
     },
     "mime": {
       "dependency": "transitive",
@@ -954,25 +1034,35 @@
       "source": "hosted",
       "version": "1.0.0"
     },
+    "nm": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nm",
+        "sha256": "2ae480aa3379716b8bb58dfebb168e2919394c92b629efaaa0baaa5d140786e6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.0"
+    },
     "objective_c": {
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e",
+        "sha256": "c965d264fd4b0b4dd402dce9d049b70656bf98d3ca108b9bc55d2544ceadbe5e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.0"
+      "version": "9.6.4"
     },
     "octo_image": {
       "dependency": "transitive",
       "description": {
         "name": "octo_image",
-        "sha256": "49c4f93afc10f1ad4fdef9db88fed9c65a8eb5d9ad0a4fa9b128d7fedeb41418",
+        "sha256": "1eabd04ba4371863a91a063feba8069f0f15c4ad9d9a72fbcd3cab1ecd86ea6c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.1.5"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1004,6 +1094,16 @@
       "source": "hosted",
       "version": "4.1.0"
     },
+    "packages_extensions": {
+      "dependency": "transitive",
+      "description": {
+        "name": "packages_extensions",
+        "sha256": "a2e207f3345fc5cbea60155842e71be1c3059b427a61ed1c5d7c41f5d03264e7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.2"
+    },
     "path": {
       "dependency": "direct main",
       "description": {
@@ -1098,11 +1198,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "066bbbc60031b63b916a3871e7bb4b6a8c5e7cec8146dafec53d1da304eff0a5",
+        "sha256": "82d31c9b321c45785ccd73bce9c63af17037116193b4000b998a4363059adb6e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.2"
+      "version": "9.6.5"
     },
     "permission_handler_html": {
       "dependency": "transitive",
@@ -1128,21 +1228,21 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_windows",
-        "sha256": "caeae01858a0a7d2df67a445ac98e1ad95e55a0e77c73044f4e9b1c8c2289cbd",
+        "sha256": "210031f00c32d61038fb4175d82dd874a426bfbae2c2af774bd4e5abb5cac755",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.4"
     },
     "petitparser": {
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
+        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.2"
+      "version": "7.1.0"
     },
     "photo_view": {
       "dependency": "direct main",
@@ -1178,11 +1278,21 @@
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "bc1bad54ad2b735816e31f8d4600cfde6c7839975085ddfbca48b6c9f7c4044e",
+        "sha256": "613646d076944f3acc125830af935b48d4b8a57a388691547bbfd25b434f4d63",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.5.4"
+    },
+    "power_extensions": {
+      "dependency": "transitive",
+      "description": {
+        "name": "power_extensions",
+        "sha256": "ad4e27d040f80bb7e566d96399b6419343d946d7c37912e1bce56c9f2b32e525",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.2"
+      "version": "0.2.4"
     },
     "provider": {
       "dependency": "direct main",
@@ -1204,95 +1314,95 @@
       "source": "hosted",
       "version": "2.2.1"
     },
+    "rational": {
+      "dependency": "transitive",
+      "description": {
+        "name": "rational",
+        "sha256": "cb808fb6f1a839e6fc5f7d8cb3b0a10e1db48b3be102de73938c627f0b636336",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.3"
+    },
     "record": {
       "dependency": "direct main",
       "description": {
         "name": "record",
-        "sha256": "82539d1372e23cf51375fdfcba084f39912bcbf9a953b75d56596691f8f11c0f",
+        "sha256": "3bbb68002de8bb2fc7178b6c955254fa882e2fe4c33fa98db4b98dd662d8a1d6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.1"
+      "version": "7.2.0"
     },
     "record_android": {
       "dependency": "transitive",
       "description": {
         "name": "record_android",
-        "sha256": "f5080279259c4ad769590f1c165762eaa4e414178adc2e2fab137103228e07ac",
+        "sha256": "68c8cb40628a460b2a8bdf746697bd798a71cca7b03b8dac20e752d50425900f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.3.0"
     },
-    "record_ios": {
+    "record_darwin": {
       "dependency": "transitive",
       "description": {
-        "name": "record_ios",
-        "sha256": "21d189f49a598af4697dac4cc9e48389ac0a1fb3e916622b5504a58d9b96313e",
+        "name": "record_darwin",
+        "sha256": "6ff6477febaa928ae3a294014f1254c766aaf6bb8f288f02cbe7cda1b9e9be87",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.0.0"
     },
     "record_linux": {
       "dependency": "transitive",
       "description": {
         "name": "record_linux",
-        "sha256": "766b3ebad3a318a42e06a5924f7eaf4d7e792f9b152d1d749f5b12c2a64bcef5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.2"
-    },
-    "record_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "record_macos",
-        "sha256": "ced7495abf3d683e8a7dbe8fc96df8ea5722837a26f922b7cb7c5de11661bb46",
+        "sha256": "a2c1680b908c899e8198ad46e553adbfba4d66fe41c1314705cf3afb888f8033",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.2.0"
     },
     "record_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "record_platform_interface",
-        "sha256": "d94b37cadb8fe203e64b0e9893271c0b71b34f2550ee7fb0c6105d650e00c1f5",
+        "sha256": "970b2a2c4ac4dc666adca8a41fefc3c4b0c62ef1dfc3c46ba5400def7155ac1a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "record_use": {
       "dependency": "transitive",
       "description": {
         "name": "record_use",
-        "sha256": "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed",
+        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "1.1.1"
     },
     "record_web": {
       "dependency": "transitive",
       "description": {
         "name": "record_web",
-        "sha256": "7f6950be87abacb05cf77eb6ca200b60f2c2a6af5d50236b5f4baf53f92e755e",
+        "sha256": "15852c45e3ac621090d919373faa5400ddffaf28403525359041132526a02b1d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.2.0"
     },
     "record_windows": {
       "dependency": "transitive",
       "description": {
         "name": "record_windows",
-        "sha256": "8195489a47b5e8246985d6213ff65aae1b14e32a0ca45dc5f680e8d503296e1b",
+        "sha256": "c708162ff3195e4b8898242410b66233a5081699f519226c4afe985d1eb877e0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "2.4.0"
     },
     "rxdart": {
       "dependency": "transitive",
@@ -1308,11 +1418,11 @@
       "dependency": "transitive",
       "description": {
         "name": "safe_local_storage",
-        "sha256": "494b982d5edb71030650ea463d939670e91b232b588323dc75229d2c5f23e7b7",
+        "sha256": "76288b689a3e1fddccb377177feed85d73fdfc64c9c3c52991e2d9aba35c4857",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.6"
+      "version": "2.0.7"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -1348,21 +1458,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "1e12aafe408aa50da80edfd679a2a6bf63ba7ab37c7fa98286da459a757b3399",
+        "sha256": "137dedccacb394b8f470d6c9b435ffc3d33faaa6ce2949c4f54a61007d64396d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.28"
+      "version": "2.5.5"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea",
+        "sha256": "89435cb71ecb1ad1bf29ef73a381f871a06f433d4182b7e2ba7243b02b2c544b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.7"
+      "version": "2.6.2"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1424,61 +1534,61 @@
       "dependency": "transitive",
       "description": {
         "name": "sqflite",
-        "sha256": "7419d02d128023f38586481c81e14e5692167f75b7f411a914b1eb50d28c010e",
+        "sha256": "ed2ff27268e051bde8f0848d6ab86e0f6c01566484d3d358a46ff5e842b36216",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4+1"
+      "version": "2.4.6"
     },
     "sqflite_android": {
       "dependency": "transitive",
       "description": {
         "name": "sqflite_android",
-        "sha256": "805b27c6fa10d8883253795e644818fbd5c87ce665459db84fbe71326cbb5421",
+        "sha256": "e75917dbfe721e6938fc4ff18d3e61549f17cf88a4eba189e2b270290d0c9be3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4"
+      "version": "2.4.6"
     },
     "sqflite_common": {
       "dependency": "transitive",
       "description": {
         "name": "sqflite_common",
-        "sha256": "da542ae39840132566b8652d6bfab108a972099a8e4377b3bcd98ae1595e6629",
+        "sha256": "35a65713b6695fbc5f3596921c8af1dfe767942c96b6c5c80a739b16a10d47eb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.13+1"
+      "version": "2.5.17"
     },
     "sqflite_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "sqflite_darwin",
-        "sha256": "dbdda396f975f74d611ffd3e6fb280ee3ee4cd2319b89278533f427e0140cf0b",
+        "sha256": "6ef57df819b502e306d0b58ba6cb614952d294b825c003feba3c47764c20a825",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4"
+      "version": "2.4.6"
     },
     "sqflite_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "sqflite_platform_interface",
-        "sha256": "c9177b2f3150ed0647b90a94307c28452fe0a5401863044216aed83addd6c7c5",
+        "sha256": "7bfeb7f9e09761147e8e3a4ff3f1d8979fe46a736f03f3805f572599ade69308",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.4"
     },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
+        "sha256": "277654b3034d17ac6f9f1cb5595db011b1d5d41e8806866db28e0abaa101c490",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.12.1"
+      "version": "1.12.2"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -1514,11 +1624,11 @@
       "dependency": "transitive",
       "description": {
         "name": "synchronized",
-        "sha256": "397b146f97613b83d84bdccb439bc8d0f3aebb6c1d14a9641e6f24201c490b2d",
+        "sha256": "a77637ebe1460f3b48cac89a790d2eb634f0a8593cab0d3f340c6db174ba9b94",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.2"
+      "version": "3.6.1+1"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1534,21 +1644,21 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.14"
     },
     "timezone": {
       "dependency": "transitive",
       "description": {
         "name": "timezone",
-        "sha256": "981d1020d6ef8fe1e7b3de5054e5b25579ae7c403d7734adc508ffc47668e9cb",
+        "sha256": "9f4e5a1a0e4fef7dd3424842c0575db01bfb7a11730e8d55753fcd5c5c98767b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.1"
+      "version": "0.11.2"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -1674,31 +1784,31 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "fa49e1674cb84acb900141714e6c6e1f9ae099827c24d141430ff6819db4e1bc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.4.4"
     },
     "vm_service": {
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "5f37239c4851efcef929cea7824e76df7f2f0970aef85d66bbc430afa40e72f0",
+        "sha256": "89b11d62e1040ee681af3b4f1c97a803ecbf010c6e8b9c5896ee5b08c3bf7b78",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.3.0"
+      "version": "15.4.0"
     },
     "web": {
       "dependency": "transitive",
       "description": {
         "name": "web",
-        "sha256": "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a",
+        "sha256": "e119e82ac4795c7925103b7cf3768191f33941b99e7ccffbd6c645201d9f606b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "1.1.2"
     },
     "web_socket": {
       "dependency": "transitive",
@@ -1734,11 +1844,11 @@
       "dependency": "transitive",
       "description": {
         "name": "windows_file_picker",
-        "sha256": "18452aa293de3b6961c6d05b0e71b4be7bb90c67635abdd3aa5c4e75dd875072",
+        "sha256": "cd1be37ada0abcfaa55bddb7410e8515844e35cd77669c35d9a28a15722299d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "workmanager": {
       "dependency": "direct main",
@@ -1814,11 +1924,11 @@
       "dependency": "transitive",
       "description": {
         "name": "xml",
-        "sha256": "67f0aff7be013d107995e9b75bf4e7f2c3ef2dfdb2c8e68024bba0a7fd5756a4",
+        "sha256": "0fe8cc98946def31cbcbc8734aa4067031e6f65ea3a78a508060bfed2200bfeb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.1"
+      "version": "7.1.0"
     },
     "yaml": {
       "dependency": "transitive",
@@ -1832,7 +1942,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": ">=3.44.0"
+    "dart": ">=3.13.0 <4.0.0",
+    "flutter": ">=3.47.0"
   }
-}
+}
\ No newline at end of file
