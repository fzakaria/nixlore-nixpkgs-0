From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] butterfly: 2.5.5 -> 2.6.3
Date: Mon, 28 Sep 2026 12:41:43 +0000
Message-ID: <567861.patch.6b0e9ab5390f@nixpkgs.nixlore.dev>
In-Reply-To: <567861@nixpkgs.nixlore.dev>
References: <567861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567861/commits/6b0e9ab5390f07acaecdb81cb0186e151c51013d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/git-hashes.json   |  27 +-
 pkgs/by-name/bu/butterfly/package.nix       |   8 +-
 pkgs/by-name/bu/butterfly/pubspec.lock.json | 687 ++++++++++----------
 3 files changed, 374 insertions(+), 348 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/git-hashes.json b/pkgs/by-name/bu/butterfly/git-hashes.json
index 375348036b1d..dfbc06b29891 100644
--- a/pkgs/by-name/bu/butterfly/git-hashes.json
+++ b/pkgs/by-name/bu/butterfly/git-hashes.json
@@ -1,15 +1,18 @@
 {
+  "barcode": "sha256-jNuJOm3pnnnp+Vx7eqxFh0SpOSDvI8wCD9gbD4856ac=",
   "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
-  "irondash_engine_context": "sha256-SaF2vZUEbamhLotu3XQhCGrDZDk9S/vQ8TGPkvJXVkw=",
-  "keybinder": "sha256-fEKJ9tK8peI07ecxz1NWBjg7li8Db46LzL8wEHKL0a0=",
-  "lw_file_system": "sha256-sSoVMgOIWIS37r2gAX2g8PNkft84aoOmHeRWVN5lz2k=",
-  "lw_file_system_api": "sha256-AMnuK6jA40lmYpYy7XASyNsGfgAqfJsEZzDbQPNo6zk=",
-  "lw_sysapi": "sha256-CQglT1gUn8sA2Agrb0KdsqSJx492tV7sRjltmwtF/bs=",
-  "material_leap": "sha256-EuuueH4gyWX9L0jzExY7/ugaxmkJkWb0pO+9QMpu8T0=",
-  "networker": "sha256-+mZjq6rdmc9e1TXY5N4g29bBLC2NFhB0NlRTBMcyBWU=",
-  "networker_crypto": "sha256-GEQUfVl0ivG5jtIj/2i/+6VLEudpcOOR7iHfNPkrJx8=",
-  "networker_socket": "sha256-GEQUfVl0ivG5jtIj/2i/+6VLEudpcOOR7iHfNPkrJx8=",
-  "phosphor_flutter": "sha256-Z5iikuoGDjRGE73Iig8WGORtedQf1EpVoxeD+B7S57c=",
-  "super_native_extensions": "sha256-HVT1s2TM9vmvuT9TxkJ24TGsUeNWnafBTD7EWJHEmos=",
-  "swamp_api": "sha256-YZhRSevfGpyV7F2dL34waca7OyzG4a7BcQekz3uJa2Q="
+  "keybinder": "sha256-fZJ+wcGHr5n2xpUojeJSIWrx1ZStmHHPdbv/CexUWOI=",
+  "lw_file_system": "sha256-ALl6Pgk/r/0v0DPLiIbVhv6avau+FYvbvS7k9DEsZE0=",
+  "lw_file_system_api": "sha256-gEHKMmvFIkfCrhmoF8U537A+qjCfO7lRWnaMliNMsxc=",
+  "lw_sysapi": "sha256-zFEXrbFh9IjP7g3yIFVFBntLE8RzloQKDkyBMAKDVOc=",
+  "material_leap": "sha256-3SA47GU0S059mKXFu8Cy3XapKqhYH8K1EyMTLXLgpR4=",
+  "networker": "sha256-FnDEgsr70tBsYXoTV43Q2QHkL0+vLCvJQ0zfAKBRvSQ=",
+  "networker_crypto": "sha256-bEcosHCwmgbBpUpL3wkUsSqi7z/0itAFRk+KCGGeWX8=",
+  "networker_socket": "sha256-bEcosHCwmgbBpUpL3wkUsSqi7z/0itAFRk+KCGGeWX8=",
+  "onenote_parser": "sha256-xlW3Nz+Rx7aRyJMwFLyFbOTP4sP5umdxlQPd4dra978=",
+  "phosphor_flutter": "sha256-QFagf2pbvJGRaCmmAoMYsTQcp4bvJjs2MwwCrvrU5z0=",
+  "popover": "sha256-yoBGJrd7+5HHvTbbxJ81j9bnT9yJBpgyOO+kl+KABHw=",
+  "settings_leap": "sha256-KjgSLD5N+3g40etoOGFErK5T4JbjllCQ4Ej/QXs27dE=",
+  "svg_normalizer": "sha256-D+uHNfywLO6+M8XccwXvGVLvk/osBuEXzjuXznnweTM=",
+  "swamp_api": "sha256-vLpp1um5do8j6sppNBgJsmqcIxXsp4zYOrhaarPKQSc="
 }
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 6979c524d782..e963f3fa5aec 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flutter344,
+  flutter347,
   fetchFromGitHub,
   runCommand,
   yq-go,
@@ -9,15 +9,15 @@
   dart,
 }:
 
-flutter344.buildFlutterApplication (finalAttrs: {
+flutter347.buildFlutterApplication (finalAttrs: {
   pname = "butterfly";
-  version = "2.5.5";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TRIchx3BK+ImF+oORU922BeOnUKG8nvyOh8luLTpi5E=";
+    hash = "sha256-wA2x3WB9XXWDgiuCOBPWawRBsAPdZzJhFVvGXxeibAM=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/bu/butterfly/pubspec.lock.json b/pkgs/by-name/bu/butterfly/pubspec.lock.json
index 844e9d2fa550..dc94595f4d98 100644
--- a/pkgs/by-name/bu/butterfly/pubspec.lock.json
+++ b/pkgs/by-name/bu/butterfly/pubspec.lock.json
@@ -4,31 +4,41 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "3b19a47f6ea7c2632760777c78174f47f6aec1e05f0cd611380d4593b8af1dbc",
+        "sha256": "1c5591cc6f252d5f440d96ab87c03e43504be552a3fa49d7cb7563f04c51fb0a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "96.0.0"
+      "version": "111.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "0c516bc4ad36a1a75759e54d5047cb9d15cded4459df01aa35a0b5ec7db2c2a0",
+        "sha256": "6c39bd5486a310e56217bed7cb1691377959f31be4227e41750107db7e6dd55c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.2.0"
+      "version": "14.7.0"
+    },
+    "analyzer_buffer": {
+      "dependency": "transitive",
+      "description": {
+        "name": "analyzer_buffer",
+        "sha256": "f890a2e708e38fbf4238ad2f9fd3d506538acdddb0cd8eb2c3e8c7bd17784b57",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.4"
     },
     "animations": {
       "dependency": "direct main",
       "description": {
         "name": "animations",
-        "sha256": "9cb469212ea51be27097f23b519d594c01171721347b55df9334fff653659e7f",
+        "sha256": "5ec868ffa78851e6f3f32e9377b780c7ae2087a5523d8b5e6df59bd8287ac5dd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "3.0.0"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -44,11 +54,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
+        "sha256": "2fda90592c0afd219c5e285618a98da835cd10df38372666093d25dfe457a2d0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.9"
+      "version": "4.7.1"
     },
     "args": {
       "dependency": "direct main",
@@ -61,7 +71,7 @@
       "version": "2.7.0"
     },
     "async": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "async",
         "sha256": "e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37",
@@ -73,11 +83,12 @@
     "barcode": {
       "dependency": "direct main",
       "description": {
-        "name": "barcode",
-        "sha256": "7b6729c37e3b7f34233e2318d866e8c48ddb46c1f7ad01ff7bb2a8de1da2b9f4",
-        "url": "https://pub.dev"
+        "path": "barcode",
+        "ref": "2963366e1c22df033e9674e801a0ca0a18ec6cfd",
+        "resolved-ref": "2963366e1c22df033e9674e801a0ca0a18ec6cfd",
+        "url": "https://github.com/CodeDoctorDE/dart_barcode.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "2.2.9"
     },
     "bloc": {
@@ -114,61 +125,71 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "45d14a0fb23e018d8287c32fc98d726ce466b231928ed9b9200f29bd3ccd39ae",
+        "sha256": "50df3d1558953a0d936401c1687cc41dbc039f9132f538c7bcb2aac2a580ae7f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.0"
+    },
+    "build_cli_annotations": {
+      "dependency": "transitive",
+      "description": {
+        "name": "build_cli_annotations",
+        "sha256": "e563c2e01de8974566a1998410d3f6f03521788160a02503b0b1f1a46c7b3d95",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "2.1.1"
     },
     "build_config": {
       "dependency": "transitive",
       "description": {
         "name": "build_config",
-        "sha256": "94eaf6708fe64408c632ef2689ca3777b112f9421306ccf4f8c84d7c5c9f83f8",
+        "sha256": "4703a785fbc3c266c5c7518589d0863f6a05078ee33f7ca5aa4b87a56f1cedd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.2"
+      "version": "1.4.0"
     },
     "build_daemon": {
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "79e05eaf15a48d7230b053a4363b8eaac0cc234bbd0134c3229455481f55cbc6",
+        "sha256": "39ab65f7c60c19af64b9ef96e6a5d3ab48355f7dddfd98a9079d55a8cb6628fc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.5"
+      "version": "4.1.7"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
+        "sha256": "96b9da39a3a8d4365aa1ca6f7655437d80f514ba13d4c21d8408cc8aacb94681",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.15.1"
+      "version": "2.17.1"
     },
     "built_collection": {
       "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "376e3dd27b51ea877c28d525560790aee2e6fbb5f20e2f85d5081027d94e2100",
+        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1"
+      "version": "5.1.2"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "31b24be6615ec7fcf70b3aa5a7469fe35826485e639a16dd7eb83ba30e4cc6a8",
+        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.7"
+      "version": "8.13.0"
     },
     "butterfly_api": {
       "dependency": "direct main",
@@ -177,67 +198,67 @@
         "relative": true
       },
       "source": "path",
-      "version": "2.5.5"
+      "version": "2.6.3"
     },
     "camera": {
       "dependency": "direct main",
       "description": {
         "name": "camera",
-        "sha256": "558230d6ce6ccea856b32d390db7e7b557adf4d9320aa614481bd3f2f608953f",
+        "sha256": "4a0863bc142f6fbfdca19161205574fd8a8f00d4753b48d214c4dfbdcc534c51",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.0+2"
+      "version": "0.12.2"
     },
     "camera_android_camerax": {
       "dependency": "transitive",
       "description": {
         "name": "camera_android_camerax",
-        "sha256": "294b02ae027ad9edc98414a25f5e958d2dc6c65e9f102f21e2b36f0f558751eb",
+        "sha256": "b5e0a2a8e63f2788139379926a9abc3a64eed5e309c1384e5db25b74f15b7307",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.4+4"
+      "version": "0.7.6+1"
     },
     "camera_avfoundation": {
       "dependency": "transitive",
       "description": {
         "name": "camera_avfoundation",
-        "sha256": "866e9cd8370f8055d005c0413937a52dc1d7a472687f0ee3ce02392955aababa",
+        "sha256": "971f7b4938ae761797dd667c078af92f1b6a1bb7760774c0cbcf9c9d4a14bdf1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.10.2"
+      "version": "0.11.1"
     },
     "camera_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "camera_platform_interface",
-        "sha256": "4524ca6eb4176b066864036ad4fe02c3e4863e63b77eadc21a5bf56824f43498",
+        "sha256": "b3083b183ef1daa408d5f0c98c8c7ac0325b490695fb4557ff4210fcf04c5984",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.1"
+      "version": "2.15.0"
     },
     "camera_web": {
       "dependency": "transitive",
       "description": {
         "name": "camera_web",
-        "sha256": "081441bd2f92b5841aa70ff4d6eddfe34078d97f9d085cc9e0f9d0102f145925",
+        "sha256": "54183db5a296cf29478dd150d7685b761f9e8eeb4a11114bcbc2792adea7cb3b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.5+5"
+      "version": "0.3.6"
     },
     "camera_windows": {
       "dependency": "direct main",
       "description": {
         "name": "camera_windows",
-        "sha256": "35d85c9eb707f6f43d08b82e9aba7b5f0347428f6334fd5d68ae9bd1bc9262af",
+        "sha256": "3d730f64bed259328029222bc8136c9c23a1b9f33e3b8acc5a2048317cc72f22",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.6+4"
+      "version": "0.3.1"
     },
     "characters": {
       "dependency": "transitive",
@@ -263,31 +284,31 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "71e43f1976c3eae2d9468a5b4d6600bf8cae61508b87f27fa1799228935d48ab",
+        "sha256": "89b8801ba49f8b593fbf2d3e59efd0f566c46cd4ba6837ae2610c72b52a0f899",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2"
+      "version": "0.6.0"
     },
     "clock": {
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
@@ -303,11 +324,11 @@
       "dependency": "direct main",
       "description": {
         "name": "connectivity_plus",
-        "sha256": "762c99f890ca8bf87f7337236f99edd42793843bc6c3631da294a76653a54bd0",
+        "sha256": "d7749fd36d8b404a4935612b94eca7c3ce3705377ab678e24ff2a4301436f741",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.3.1"
+      "version": "7.3.2"
     },
     "connectivity_plus_platform_interface": {
       "dependency": "transitive",
@@ -343,31 +364,31 @@
       "dependency": "direct main",
       "description": {
         "name": "cross_file",
-        "sha256": "92c9c43c383bfa1c32079d3bc492d55d6d4318044b7b47edaff8971cbb555c51",
+        "sha256": "f141ea4f277af142a0356955707f6556f37b03947d39d55585981a06ca437bd6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.5+4"
+      "version": "0.3.5+5"
     },
     "crypto": {
-      "dependency": "transitive",
+      "dependency": "direct main",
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
     "cryptography_flutter_plus": {
       "dependency": "direct main",
       "description": {
         "name": "cryptography_flutter_plus",
-        "sha256": "d880a6d98b8a1f46cdde6710c219a324cba97fcf8b1883467920ba6fc183fc5d",
+        "sha256": "daf0914823fc11d4f81044114967163c1d14c0e2517d138d3998ee1559be69de",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.2.0"
     },
     "cryptography_plus": {
       "dependency": "direct main",
@@ -389,6 +410,16 @@
       "source": "hosted",
       "version": "1.0.2"
     },
+    "cupertino_ui": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cupertino_ui",
+        "sha256": "369e39a1c5c030a6212589c3da1809920b1c2cfade7b02aade7695bfa4b88c3a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.6"
+    },
     "dart_leap": {
       "dependency": "transitive",
       "description": {
@@ -404,67 +435,37 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_mappable",
-        "sha256": "960746478faaa68ed6b9d3c6fd03c87c7b8614e6c33e75fe1b0c6d7a60adcf29",
+        "sha256": "9515fee2997a47c22a7e55d7c38c63ff395688c0f8152a7b9bd2831b082a6d55",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.10.0"
     },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "29f7ecc274a86d32920b1d9cfc7502fa87220da41ec60b55f329559d5732e2b2",
+        "sha256": "a0e4f65339b31eb6a9e6a12e14b4682a48d46fbc54a82f4a702396fbdbac63a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.7"
+      "version": "3.1.14"
     },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "792974a4007974fbc5c1b5433eb2330a9db3e368c3f906253af4c007d0f49a91",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.7.13"
-    },
-    "device_info_plus": {
-      "dependency": "transitive",
-      "description": {
-        "name": "device_info_plus",
-        "sha256": "0891702f96b2e465fe567b7ec448380e6b1c14f60af552a8536d9f583b6b8442",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "13.2.0"
-    },
-    "device_info_plus_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "device_info_plus_platform_interface",
-        "sha256": "04b173a92e2d9161dfead145667037c8d834db725ce2e7b942bfe18fd2f45a46",
+        "sha256": "f7db8504e715b835f5ebe5fe74604ccd961d504c73389a5d8e81bafc2e2f3612",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.0"
+      "version": "0.8.0"
     },
     "dynamic_color": {
       "dependency": "direct main",
       "description": {
         "name": "dynamic_color",
-        "sha256": "4aeb76de323e8eb660bab5557d826ad7ebbf1434a598f0c6aa8a11a9696a6757",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.9.0"
-    },
-    "equatable": {
-      "dependency": "direct main",
-      "description": {
-        "name": "equatable",
-        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
+        "sha256": "869b3bce0100eb519768ecd71c0111f0b5ea679f5f62e1f59c49d80067e730c5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
@@ -510,16 +511,6 @@
       "source": "hosted",
       "version": "7.0.1"
     },
-    "file_picker": {
-      "dependency": "direct main",
-      "description": {
-        "name": "file_picker",
-        "sha256": "fdc6a37f715d19f35b131decf1ce39242eeed5ddae18c0818c3eccb731ab76be",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "12.0.0-beta.7"
-    },
     "fixnum": {
       "dependency": "transitive",
       "description": {
@@ -534,21 +525,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flex_color_scheme",
-        "sha256": "ab854146f201d2d62cc251fd525ef023b84182c4a0bfe4ae4c18ffc505b412d3",
+        "sha256": "77973145524ae7aab669cd1debe4971f4ec256771b205f3da1ac33f147df5f79",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.4.0"
+      "version": "9.0.0"
     },
     "flex_seed_scheme": {
       "dependency": "transitive",
       "description": {
         "name": "flex_seed_scheme",
-        "sha256": "a3183753bbcfc3af106224bff3ab3e1844b73f58062136b7499919f49f3667e7",
+        "sha256": "08f9ee11f9a08c2dee76d0a07ea824c8a09ea4db9456e32ac4f6dfb34d28392c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.1"
+      "version": "5.0.1"
     },
     "flutter": {
       "dependency": "direct main",
@@ -618,45 +609,65 @@
       "source": "hosted",
       "version": "2.0.35"
     },
+    "flutter_rust_bridge": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_rust_bridge",
+        "sha256": "ec69331e2335ab4d456c0a9fc700892c2c85b72b9c0cb39df3ecfe8833d5d5c8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.13.0"
+    },
+    "flutter_rust_bridge_hooks": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_rust_bridge_hooks",
+        "sha256": "19900fbcaa8ddc2a4f1b13994ef34393eda129ebccc59ceb887a8fd2cf5def3e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.13.0"
+    },
     "flutter_secure_storage": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "7686b1d6a29985dcbb808c59518226e603e3bfa7c0ddfd1a0d00e4cda77c868e",
+        "sha256": "d4e1fb6b2cb524868929e78dc0282fa000554b22060fb53789dc481c9fc95bb8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.3.1"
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
       "description": {
         "name": "flutter_secure_storage_linux",
-        "sha256": "76fa9c841b3b1619fc5b5bc36efc7d158fa2356f223b6caeb1d0c80a54168546",
+        "sha256": "caa75bd78f017422912e3a904933113b2428eb79f981ac37acd2dd2a700458ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "flutter_secure_storage_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_platform_interface",
-        "sha256": "788060052712555182aba55ecb5f8b6e5cb9cfe8f776c83249a61fe3ce877db4",
+        "sha256": "64951127f001f546891c86f414972bf49ef2c4c8a4c92c65f5790cc0c9100045",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.3"
+      "version": "2.1.1"
     },
     "flutter_secure_storage_web": {
       "dependency": "transitive",
@@ -682,11 +693,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "35882981abcbfb8c15b286f0cd690ff25bac12d95eff3e25ee207f37d4c42e7f",
+        "sha256": "455a22036f8d1b7c74f53283c8644d6af2f6f7c9ec72c7b06a2ff70fb3954a54",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "2.4.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -704,14 +715,14 @@
       "dependency": "direct dev",
       "description": {
         "name": "freezed",
-        "sha256": "f23ea33b3863f119b58ed1b586e881a46bd28715ddcc4dbc33104524e3434131",
+        "sha256": "cb910646cb09265d49077b63b600ef1f5a718c1d6031836432237ddeabae1b12",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.5"
+      "version": "4.0.3"
     },
     "freezed_annotation": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "freezed_annotation",
         "sha256": "7294967ff0a6d98638e7acb774aac3af2550777accd8149c90af5b014e6d44d8",
@@ -730,31 +741,31 @@
       "dependency": "transitive",
       "description": {
         "name": "get_it",
-        "sha256": "568d62f0e68666fb5d95519743b3c24a34c7f19d834b0658c46e26d778461f66",
+        "sha256": "2b5c6b077aad30bba9782178baff6076a2044141f1d5f2f15b43bca3fbe74874",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.2.1"
+      "version": "9.3.0"
     },
     "glob": {
       "dependency": "transitive",
       "description": {
         "name": "glob",
-        "sha256": "c3f1ee72c96f8f78935e18aa8cecced9ab132419e8625dc187e1c2408efc20de",
+        "sha256": "218aeb56050c714f62a3182775320dfa04602b55074873e24e31bbd39bda96fb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.2.0"
     },
     "go_router": {
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "55973bf1b27790489f8710ea615fe939f911ddcc5986fe97305e4fc19fa29ee9",
+        "sha256": "d4105f50c438c37d0d1372b1fbf1617fe9be398b559fa29d2067756ebbd42b69",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "17.4.0"
+      "version": "18.1.4"
     },
     "graphs": {
       "dependency": "transitive",
@@ -780,21 +791,21 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "03a564c3704524ee0f7fc56fc621e8796cc2eb8c24d1f1a33b34979815b285c4",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "html": {
       "dependency": "direct main",
       "description": {
         "name": "html",
-        "sha256": "6d1264f2dffa1b1101c25a91dff0dc2daee4c18e87cd8538729773c073dbf602",
+        "sha256": "43b67b8f43321ab066817dfac5619596c98bb1b61624e77203bb4351785f9699",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.15.6"
+      "version": "0.15.7"
     },
     "http": {
       "dependency": "direct main",
@@ -810,11 +821,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http_multi_server",
-        "sha256": "aa6199f908078bb1c5efb8d8638d4ae191aac11b311132c3ef48ce352fb52ef8",
+        "sha256": "361668bdd71f0ae2dc6d17b75a593520f3c414af6534f9eed1aa72049dd71d18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "3.2.3"
     },
     "http_parser": {
       "dependency": "transitive",
@@ -830,24 +841,24 @@
       "dependency": "direct main",
       "description": {
         "name": "idb_shim",
-        "sha256": "bc66cfd9afb17b3e1e966bbf0d16fa3cc782dfb058351f15daf4105a48033dca",
+        "sha256": "507d8f3154fa4e41165941c5aa8509c6bf155bb30f76ba25a00d1e7ba1dd64c9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.9.7"
+      "version": "2.11.3"
     },
     "image": {
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "6300175e00616bbc832e2fc91bfa4d776af5402c81c7151bee6905bb08473c52",
+        "sha256": "bc13f61f0f5cb77936e78ae5dae3800f442718dac5d2bc4654f03c239230ed0c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.9.1"
+      "version": "4.13.1"
     },
     "integration_test": {
-      "dependency": "direct main",
+      "dependency": "direct dev",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
@@ -856,62 +867,41 @@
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
     "io": {
       "dependency": "transitive",
       "description": {
         "name": "io",
-        "sha256": "dfd5a80599cf0165756e3181807ed3e77daf6dd4137caaad72d0b7931597650b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.5"
-    },
-    "irondash_engine_context": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "engine_context/dart",
-        "ref": "06272db8cf132d89f9e93ce71a5af75251a98e16",
-        "resolved-ref": "06272db8cf132d89f9e93ce71a5af75251a98e16",
-        "url": "https://github.com/CodeDoctorDE/irondash"
-      },
-      "source": "git",
-      "version": "0.5.5"
-    },
-    "irondash_message_channel": {
-      "dependency": "transitive",
-      "description": {
-        "name": "irondash_message_channel",
-        "sha256": "b4101669776509c76133b8917ab8cfc704d3ad92a8c450b92934dd8884a2f060",
+        "sha256": "2635216ca6a737e60de577ffa1a48a0bec76ca8a62917cfc1bb88c14c570646f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.0"
+      "version": "1.1.0"
     },
     "jni": {
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "f038e58b4dc2c9037f50e233175086337e0b305e356d28211bf55f21c504cbd3",
+        "sha256": "2e91e6087291affd10b31b6c872f3e3ac7dc5d93b51b5ba485d930c8f08bde6c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "1.1.2"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "7b717011ea40d04fd47c2731d3d1d36eb99eba3435c2753d62489e8c3c9991d5",
+        "sha256": "0dd33d67797560f66e961a6053882d4df54bd345bf063b8fe7ea133f7ad8b191",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.2"
+      "version": "1.0.4+1"
     },
     "jni_util": {
       "dependency": "transitive",
@@ -937,18 +927,18 @@
       "dependency": "direct dev",
       "description": {
         "name": "json_serializable",
-        "sha256": "e45aefa0324f08c683caafbb94b72837aa6193c61822799c916e45f4a263113d",
+        "sha256": "cc7822761b40be9237bcaae62b755ffe5453ceff96a0001f1f5f2439251c66f1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.14.1"
+      "version": "6.15.2"
     },
     "keybinder": {
       "dependency": "direct main",
       "description": {
         "path": "packages/keybinder",
-        "ref": "81eed1f96a53956b10f3ccfe4bc573bc17da5979",
-        "resolved-ref": "81eed1f96a53956b10f3ccfe4bc573bc17da5979",
+        "ref": "401cae032d1d5fb24bde61fae5bdd63d55bb5102",
+        "resolved-ref": "401cae032d1d5fb24bde61fae5bdd63d55bb5102",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1008,8 +998,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_file_system",
-        "ref": "956b2f21a37a87d5824361ca30966782a9fbb467",
-        "resolved-ref": "956b2f21a37a87d5824361ca30966782a9fbb467",
+        "ref": "ab5e6d74cb9ebbd4f5694274c076cb8fb4d0cd06",
+        "resolved-ref": "ab5e6d74cb9ebbd4f5694274c076cb8fb4d0cd06",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1019,8 +1009,8 @@
       "dependency": "transitive",
       "description": {
         "path": "packages/lw_file_system_api",
-        "ref": "37594211585889e35e65dad382d4fdcf29ac69a0",
-        "resolved-ref": "37594211585889e35e65dad382d4fdcf29ac69a0",
+        "ref": "bf485db932900f9cec5b0f26441b9551d754130a",
+        "resolved-ref": "bf485db932900f9cec5b0f26441b9551d754130a",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1030,8 +1020,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_sysapi",
-        "ref": "9ed4b941a90a38d38b9bfc2841df65e7871fd558",
-        "resolved-ref": "9ed4b941a90a38d38b9bfc2841df65e7871fd558",
+        "ref": "0624d6d50d49e16d831e1c1a68875dfa54b9afe0",
+        "resolved-ref": "0624d6d50d49e16d831e1c1a68875dfa54b9afe0",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1051,11 +1041,11 @@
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
@@ -1071,32 +1061,42 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/material_leap",
-        "ref": "2195d9d509f5ba2c5c823491d93cac4d6136b597",
-        "resolved-ref": "2195d9d509f5ba2c5c823491d93cac4d6136b597",
+        "ref": "a2250830a0eec50683f3e484b1b2b12b4c155f67",
+        "resolved-ref": "a2250830a0eec50683f3e484b1b2b12b4c155f67",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
       "version": "0.0.1"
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
     "meta": {
-      "dependency": "direct overridden",
+      "dependency": "transitive",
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
       "description": {
         "name": "mime",
-        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
+        "sha256": "bd47de35f07e27267e69c8c8b22edf9473bfee170a60d60fcc93730c5144b7f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "mocktail": {
       "dependency": "direct dev",
@@ -1118,6 +1118,26 @@
       "source": "hosted",
       "version": "3.18.0"
     },
+    "native_toolchain_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_c",
+        "sha256": "120b6fc66acd8a5ddeaeb1e59b78836bb3ec9919bd9d9dfb1e2401985710c2c0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.19.6"
+    },
+    "native_toolchain_rust": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_rust",
+        "sha256": "dc8e5f20c0cb7052372bc302f075607086d86354b37199e89ec9d3d35589e519",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.7"
+    },
     "nested": {
       "dependency": "transitive",
       "description": {
@@ -1132,11 +1152,11 @@
       "dependency": "direct main",
       "description": {
         "name": "network_info_plus",
-        "sha256": "096a700e2321507e2e587487a442b9baa7ba6cd4e70e3cc1ebbb8327d2632c2d",
+        "sha256": "1092fa12c72e72578ae1e43eea1ffc0883f82ee0e0e24e725531168a564c52e7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.1"
+      "version": "8.2.2"
     },
     "network_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1152,8 +1172,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker",
-        "ref": "4e2219e6b447edbd793a692116e41362ea0954c9",
-        "resolved-ref": "4e2219e6b447edbd793a692116e41362ea0954c9",
+        "ref": "f7ba7bc32a37ffb5e8b5f63a3b1fbbb32e567c28",
+        "resolved-ref": "f7ba7bc32a37ffb5e8b5f63a3b1fbbb32e567c28",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1163,8 +1183,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker_crypto",
-        "ref": "db4a5c69a6928031155add4b42374be584b8e24a",
-        "resolved-ref": "db4a5c69a6928031155add4b42374be584b8e24a",
+        "ref": "da60928e30f783a68e2daa48911f76b67c730c09",
+        "resolved-ref": "da60928e30f783a68e2daa48911f76b67c730c09",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1174,8 +1194,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker_socket",
-        "ref": "db4a5c69a6928031155add4b42374be584b8e24a",
-        "resolved-ref": "db4a5c69a6928031155add4b42374be584b8e24a",
+        "ref": "da60928e30f783a68e2daa48911f76b67c730c09",
+        "resolved-ref": "da60928e30f783a68e2daa48911f76b67c730c09",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1185,51 +1205,62 @@
       "dependency": "transitive",
       "description": {
         "name": "nm",
-        "sha256": "2c9aae4127bdc8993206464fcc063611e0e36e72018696cd9631023a31b24254",
+        "sha256": "2ae480aa3379716b8bb58dfebb168e2919394c92b629efaaa0baaa5d140786e6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.6.0"
     },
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
     "one_dollar_unistroke_recognizer": {
       "dependency": "direct main",
       "description": {
         "name": "one_dollar_unistroke_recognizer",
-        "sha256": "599a074c6cec9c1517e382368e5ea470abbd04a82fe3700472a7b042de882384",
+        "sha256": "7bb8c50f09eeeda2ceea230cdce55e18658671018bd0940bd098aad5796aabde",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.4"
+      "version": "1.3.5"
+    },
+    "onenote_parser": {
+      "dependency": "direct main",
+      "description": {
+        "path": "packages/onenote_parser",
+        "ref": "dcccf14111b0305bd1c5051a0e5ae0ed78af4439",
+        "resolved-ref": "dcccf14111b0305bd1c5051a0e5ae0ed78af4439",
+        "url": "https://github.com/LinwoodDev/dart_pkgs.git"
+      },
+      "source": "git",
+      "version": "0.0.1"
     },
     "package_config": {
       "dependency": "transitive",
       "description": {
         "name": "package_config",
-        "sha256": "f096c55ebb7deb7e384101542bfba8c52696c1b56fca2eb62827989ef2353bbc",
+        "sha256": "ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "3.0.0"
     },
     "package_info_plus": {
       "dependency": "direct main",
       "description": {
         "name": "package_info_plus",
-        "sha256": "127e1751e37ffb2ff4658beeaca77bad0c27bf5f932bd3a501c2296926d4b481",
+        "sha256": "73ef2cd5c11a7548f9b7f6fc2a4f6113de2e64aa2a70de63feede95548822908",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.2.1"
+      "version": "10.2.2"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1325,41 +1356,41 @@
       "dependency": "transitive",
       "description": {
         "name": "pdfium_dart",
-        "sha256": "86e95c66b09f3245b95c4924f2edce8d4f7c9786876e5c5ee8e36b104a94bbb0",
+        "sha256": "caf60231f755418e66e76ad0699503b09b03bd8bd8949f1c7a532239c80d7531",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.5"
+      "version": "0.4.2"
     },
     "pdfium_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "pdfium_flutter",
-        "sha256": "0b115c0917aef9cf6bb9c4d47d0efc61d97f44844cd76287c921f997c26cf15d",
+        "sha256": "4b98ef6d86ada59ad99abd07cf90871929fa733677d6fbcac83a4f575e759ac3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.3"
+      "version": "0.4.2"
     },
     "pdfrx": {
       "dependency": "direct main",
       "description": {
         "name": "pdfrx",
-        "sha256": "acce61944c31bd36f0c3031b1bbf41f59d0b0d4e5e27614fbdc74ff093d55464",
+        "sha256": "98041d7076304542d047ada21cd759994ebb097a98f2949be79ddf07b13f006b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.7"
+      "version": "2.12.1"
     },
     "pdfrx_engine": {
       "dependency": "transitive",
       "description": {
         "name": "pdfrx_engine",
-        "sha256": "ef8f8cfa64255bfc91a559dd2d32d7cfe7a0f8003bac297bbf9a0aed1182fae5",
+        "sha256": "67faaaac9de5d0e76c3f5742d943e13731c70a5e3fdabf59e0c9049b10a1c5da",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.6"
+      "version": "0.9.2"
     },
     "perfect_freehand": {
       "dependency": "direct main",
@@ -1375,42 +1406,32 @@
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
     "phosphor_flutter": {
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "f7479596c67239e755ab1fe3bade84895bfd6222",
-        "resolved-ref": "f7479596c67239e755ab1fe3bade84895bfd6222",
+        "ref": "571650ac818f95a6c1f48f1bf3d33a010505d2c9",
+        "resolved-ref": "571650ac818f95a6c1f48f1bf3d33a010505d2c9",
         "url": "https://github.com/CodeDoctorDE/phosphor-flutter.git"
       },
       "source": "git",
       "version": "2.1.0"
     },
-    "pixel_snap": {
-      "dependency": "transitive",
-      "description": {
-        "name": "pixel_snap",
-        "sha256": "677410ea37b07cd37ecb6d5e6c0d8d7615a7cf3bd92ba406fd1ac57e937d1fb0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.5"
-    },
     "platform": {
       "dependency": "transitive",
       "description": {
         "name": "platform",
-        "sha256": "5d6b1b0036a5f331ebc77c850ebc8506cbc1e9416c27e59b439f917a902a4984",
+        "sha256": "a36d119c13416516a7b5913fbe8af8531e11633d784c550b2125f76c758524ec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.6"
+      "version": "3.2.0"
     },
     "plugin_platform_interface": {
       "dependency": "transitive",
@@ -1426,41 +1447,42 @@
       "dependency": "transitive",
       "description": {
         "name": "pool",
-        "sha256": "978783255c543aa3586a1b3c21f6e9d720eb315376a915872c61ef8b5c20177d",
+        "sha256": "4177f68c237ea2128d1bee66ac17b2ce05ba3dbaafcbdd54c5d40a39d0b6b11c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.2"
+      "version": "1.5.3"
     },
     "popover": {
       "dependency": "direct main",
       "description": {
-        "name": "popover",
-        "sha256": "2b2e1c40658b05089ac9365211983ebdad067d34b9d8fa0313434b38f7efff07",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "8b73219ac9c6bc7e8690d3b01a9920877f654eeb",
+        "resolved-ref": "8b73219ac9c6bc7e8690d3b01a9920877f654eeb",
+        "url": "https://github.com/CodeDoctorDE/popover.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.4.0"
     },
     "posix": {
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "bc1bad54ad2b735816e31f8d4600cfde6c7839975085ddfbca48b6c9f7c4044e",
+        "sha256": "613646d076944f3acc125830af935b48d4b8a57a388691547bbfd25b434f4d63",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.2"
+      "version": "6.5.4"
     },
     "process": {
       "dependency": "transitive",
       "description": {
         "name": "process",
-        "sha256": "c6248e4526673988586e8c00bb22a49210c258dc91df5227d5da9748ecf79744",
+        "sha256": "4242ba3508d37e01808bdf71ad1d5bb93a8d671bf2e7450e6b1b353fb0808891",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.5"
+      "version": "5.0.6"
     },
     "provider": {
       "dependency": "transitive",
@@ -1476,41 +1498,41 @@
       "dependency": "transitive",
       "description": {
         "name": "pub_semver",
-        "sha256": "5bfcf68ca79ef689f8990d1160781b4bad40a3bd5e5218ad4076ddb7f4081585",
+        "sha256": "261236774e8b1d69cfc6b9eabbc96c40f25e7a2d6b171f3385d4f65d5734fb24",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.2.1"
     },
     "pubspec_parse": {
       "dependency": "transitive",
       "description": {
         "name": "pubspec_parse",
-        "sha256": "0560ba233314abbed0a48a2956f7f022cce7c3e1e73df540277da7544cad4082",
+        "sha256": "9ac81c01ffd6a9cf9b2713288834fbaaf6aebde05ffdf02d380e68b8e06f27d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.7.0"
     },
     "qr": {
       "dependency": "transitive",
       "description": {
         "name": "qr",
-        "sha256": "5a1d2586170e172b8a8c8470bbbffd5eb0cd38a66c0d77155ea138d3af3a4445",
+        "sha256": "f9461594b257c2ec882159fb8100db28408f6aacdba5b21f109708bce2e482b6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "4.0.1"
     },
     "record_use": {
       "dependency": "transitive",
       "description": {
         "name": "record_use",
-        "sha256": "af37186ff9ede46fa32f152526c48f46c5b3ad7d3d5a566140cb5df3dc4ed737",
+        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.1.1"
     },
     "reorderable_grid": {
       "dependency": "direct main",
@@ -1596,21 +1618,32 @@
       "dependency": "transitive",
       "description": {
         "name": "sembast",
-        "sha256": "a58b26925e23071cf0f4754d8449aabe829e9a9930a872fb18e6ae4c2c88e025",
+        "sha256": "4f71f8c95105918fa207065429c913f38d0fb05fec9f3a745bbf4c113f5d482b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.8.9+1"
+      "version": "3.10.1"
+    },
+    "settings_leap": {
+      "dependency": "direct main",
+      "description": {
+        "path": "packages/settings_leap",
+        "ref": "52d42f7834b50140282ed23b88d43da421217ec0",
+        "resolved-ref": "52d42f7834b50140282ed23b88d43da421217ec0",
+        "url": "https://github.com/LinwoodDev/dart_pkgs.git"
+      },
+      "source": "git",
+      "version": "0.1.0"
     },
     "share_plus": {
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "34f00f9becd2743c1fb05363d624f9f70d37f7ccdcdda47450bc0b8c9d327b8c",
+        "sha256": "db40767f130189d53f3ae8a6393c217ff4a492da1baff718a9873679c0c00224",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.3.0"
+      "version": "13.3.1"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
@@ -1626,31 +1659,31 @@
       "dependency": "direct main",
       "description": {
         "name": "shared_preferences",
-        "sha256": "c3025c5534b01739267eb7d76959bbc25a6d10f6988e1c2a3036940133dd10bf",
+        "sha256": "1e85e0dccf5b4a016077fea7dfbb4a7cb39c759ac1596fcf60c06deadb7da91f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.5"
+      "version": "2.5.6"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "0634e64bd719f89c012f392938e173521f535d3ecaf66558fa94a056d22b5cc7",
+        "sha256": "137dedccacb394b8f470d6c9b435ffc3d33faaa6ce2949c4f54a61007d64396d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.27"
+      "version": "2.5.5"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "4e7eaffc2b17ba398759f1151415869a34771ba11ebbccd1b0145472a619a64f",
+        "sha256": "89435cb71ecb1ad1bf29ef73a381f871a06f433d4182b7e2ba7243b02b2c544b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.6"
+      "version": "2.6.2"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1696,11 +1729,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shelf",
-        "sha256": "e7dd780a7ffb623c57850b33f43309312fc863fb6aa3d276a754bb299839ef12",
+        "sha256": "e75e9cf311d7fd712048038cc17c25199c38536c20330d53e7db058b543d5a48",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.2"
+      "version": "1.4.3"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -1722,21 +1755,21 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "a603f1fb984a7391ae5978d1b92bfaaa08b350dca5c825256f925818f7943bf5",
+        "sha256": "833ea7d15b5be79949d3d6c077da0267a0bd93c16897b36a771395a91e63086e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.4"
+      "version": "4.3.1"
     },
     "source_helper": {
       "dependency": "transitive",
       "description": {
         "name": "source_helper",
-        "sha256": "5e6f216fdf6376c9f3852381ae037499797a3385377d388b011dac98d303c67c",
+        "sha256": "279126bce72de3f2b7d4756408a4157988cf6bb4815be551bf55851aa00e9984",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.13"
+      "version": "1.4.0"
     },
     "source_span": {
       "dependency": "transitive",
@@ -1752,11 +1785,11 @@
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
@@ -1772,11 +1805,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stream_transform",
-        "sha256": "ad47125e588cfd37a9a7f86c7d6356dde8dfe89d071d293f80ca9e9273a33871",
+        "sha256": "a00e5f18bffc764f923e7dec1038527f7fe7a1791361a7117f0358193f13d53a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.1.2"
     },
     "string_scanner": {
       "dependency": "transitive",
@@ -1788,33 +1821,23 @@
       "source": "hosted",
       "version": "1.4.1"
     },
-    "super_clipboard": {
+    "svg_normalizer": {
       "dependency": "direct main",
       "description": {
-        "name": "super_clipboard",
-        "sha256": "e73f3bb7e66cc9260efa1dc507f979138e7e106c3521e2dda2d0311f6d728a16",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.9.1"
-    },
-    "super_native_extensions": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "super_native_extensions",
-        "ref": "b4c00b9856670c67c983e4acc583f7e01e7ddba5",
-        "resolved-ref": "b4c00b9856670c67c983e4acc583f7e01e7ddba5",
-        "url": "https://github.com/CodeDoctorDE/super_native_extensions"
+        "path": "packages/svg_normalizer",
+        "ref": "4af814c72f8fb9ff0ebf8c87afda9934b8f5df08",
+        "resolved-ref": "4af814c72f8fb9ff0ebf8c87afda9934b8f5df08",
+        "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
-      "version": "0.9.1"
+      "version": "0.1.0"
     },
     "swamp_api": {
       "dependency": "direct main",
       "description": {
         "path": "api",
-        "ref": "49dcf870f0c0861b3422cae3ea8e037eacf48575",
-        "resolved-ref": "49dcf870f0c0861b3422cae3ea8e037eacf48575",
+        "ref": "7ac51e6e369070cb0dbabe16364bef4ec52bda35",
+        "resolved-ref": "7ac51e6e369070cb0dbabe16364bef4ec52bda35",
         "url": "https://github.com/LinwoodDev/Swamp.git"
       },
       "source": "git",
@@ -1834,51 +1857,51 @@
       "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "61894a1956de6b4fc1aefd0892e109514a1a706cbece3ac59decd90ff5a7a423",
+        "sha256": "a77637ebe1460f3b48cac89a790d2eb634f0a8593cab0d3f340c6db174ba9b94",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.1+1"
+      "version": "3.6.1+1"
     },
     "talker": {
       "dependency": "direct main",
       "description": {
         "name": "talker",
-        "sha256": "57b160b70123fdb28cc1035987e4718bce5715c724a40ff74d6466d1559de68a",
+        "sha256": "8ff6a942960ffdecc659dbf2ae339630ca0484ddc64345c89dd18a30e9d997bd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.20"
+      "version": "5.2.0"
     },
     "talker_bloc_logger": {
       "dependency": "direct main",
       "description": {
         "name": "talker_bloc_logger",
-        "sha256": "340e47226be980c7478fcc9070678b565c5b8ce763107ae49eaa2fb24c9e1f79",
+        "sha256": "5a80e841511291b674ff0b98e644fc50b3283098e442fac77ba3fc9a59464505",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.20"
+      "version": "5.2.0"
     },
     "talker_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "talker_flutter",
-        "sha256": "9be092f9661d217edcfb3e2d7e3581a290a69ecfbbd2e19e582ff9d49e7f0e97",
+        "sha256": "ad16695e7543a88e7f8ca0c95612af03c3cd0f62ce063228819c198b443f04fa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.20"
+      "version": "5.2.0"
     },
     "talker_logger": {
       "dependency": "transitive",
       "description": {
         "name": "talker_logger",
-        "sha256": "b24550d115f209a1b84a697d65f5ec0fa9eb483735c802f18077692fa83cb5f8",
+        "sha256": "cb06b63799a38afd13887de2f5230b051952a69f0bce5c21c81906d6e8400228",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.20"
+      "version": "5.2.0"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1894,11 +1917,21 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
+        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.12"
+    },
+    "toml": {
+      "dependency": "transitive",
+      "description": {
+        "name": "toml",
+        "sha256": "35a35f782228656a2af31e8c73d1353cc4ef3d683fd68af1111b44631879c05e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.18.0"
     },
     "tuple": {
       "dependency": "transitive",
@@ -1934,51 +1967,51 @@
       "dependency": "direct main",
       "description": {
         "name": "url_launcher",
-        "sha256": "f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8",
+        "sha256": "e8cc955c97e06df9879140a1fe301f3d493f01b7c62dec7f46834be31d7e9fda",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.2"
+      "version": "6.3.3"
     },
     "url_launcher_android": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "b413d49b73867ac08dd2f9890efd3cc11f2a0e577618d50843440a1fb3776c32",
+        "sha256": "611e87fb320b70d1dd721dc46af89c98aceccea9b31fde49e084591414e0c610",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.32"
+      "version": "6.3.33"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "580fe5dfb51671ae38191d316e027f6b76272b026370708c2d898799750a02b0",
+        "sha256": "8faa1aab294f1ab4040b43660c887b0418d5fa4f0cffef76a484e6aa1092eb4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.4.1"
+      "version": "6.4.2"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_linux",
-        "sha256": "d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a",
+        "sha256": "10f86fef4c2c43563fa6c211ff9cf757adf4d3ab762c56bd430664a947d70cd0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "3.2.3"
     },
     "url_launcher_macos": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "368adf46f71ad3c21b8f06614adb38346f193f3a59ba8fe9a2fd74133070ba18",
+        "sha256": "5e835a3b869c2d70325349c81c5a45c28e20791265b67b2669da6b08c5cd5201",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.5"
+      "version": "3.2.6"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -2004,11 +2037,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f",
+        "sha256": "6c5ad3f22cd4c38e089b81963b3cd7bb83b111b2df5dce008bb066162f42e429",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.5"
+      "version": "3.1.6"
     },
     "uuid": {
       "dependency": "transitive",
@@ -2024,51 +2057,51 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "9d0e3b9cb16542ad660daee871e726a10d13a93b7b5391677c3160e8f5e83935",
+        "sha256": "06081e4f2d8f17c306aa58989520694b463ad411bc7c7b93e76afa3e41ca17ac",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.3"
+      "version": "1.3.1"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_codec",
-        "sha256": "99fd9fbd34d9f9a32efd7b6a6aae14125d8237b10403b422a6a6dfeac2806146",
+        "sha256": "023f3afd1b08d040406e7ccc324f5173c04762a59e374f29d04cef00a4940742",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.13"
+      "version": "1.2.0"
     },
     "vector_graphics_compiler": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "4dca4feb77dc3ec7f6e27e49c53241eb8217f55e4f9b12599a27f8903bca5682",
+        "sha256": "7d3d604c1ede26711f865f74e9273c5c5504ac449f3d92faa722878dbac88807",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.0"
+      "version": "1.3.6"
     },
     "vector_math": {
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
-        "sha256": "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360",
+        "sha256": "89b11d62e1040ee681af3b4f1c97a803ecbf010c6e8b9c5896ee5b08c3bf7b78",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.2.0"
+      "version": "15.4.0"
     },
     "watcher": {
       "dependency": "transitive",
@@ -2084,11 +2117,11 @@
       "dependency": "direct main",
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
@@ -2114,11 +2147,11 @@
       "dependency": "transitive",
       "description": {
         "name": "webdriver",
-        "sha256": "2f3a14ca026957870cfd9c635b83507e0e51d8091568e90129fbf805aba7cade",
+        "sha256": "28b82ec894fed45dd71c23ba62d1af973ed97dd59a4f5790a4d38b0b13e5657e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "3.2.0"
     },
     "win32": {
       "dependency": "transitive",
@@ -2130,16 +2163,6 @@
       "source": "hosted",
       "version": "6.4.0"
     },
-    "win32_registry": {
-      "dependency": "transitive",
-      "description": {
-        "name": "win32_registry",
-        "sha256": "73b1d78920a9d6e03f8b4e43e612b87bf3152a0e5c5e5150267762b7c4116904",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.3"
-    },
     "window_manager": {
       "dependency": "direct main",
       "description": {
@@ -2174,15 +2197,15 @@
       "dependency": "transitive",
       "description": {
         "name": "yaml",
-        "sha256": "b9da305ac7c39faa3f030eccd175340f968459dae4af175130b3fc47e40d76ce",
+        "sha256": "f67cdd8e07d3c6329146aaef1ba043542b3134c12489f553ca9a7435d1068aea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.3"
+      "version": "3.1.4"
     }
   },
   "sdks": {
-    "dart": ">=3.12.2 <4.0.0",
-    "flutter": "3.44.9"
+    "dart": ">=3.13.0 <4.0.0",
+    "flutter": "3.47.9"
   }
 }
