From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: 1.18.0 -> 1.19.0
Date: Sat, 05 Dec 2026 14:25:16 +0000
Message-ID: <597948.patch.d025e3945cfe@nixpkgs.nixlore.dev>
In-Reply-To: <597948@nixpkgs.nixlore.dev>
References: <597948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597948/commits/d025e3945cfe118d5ecc46e3a2590af43efd822d
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/darwin.nix        |   2 +-
 pkgs/by-name/lo/localsend/linux.nix         |   4 +-
 pkgs/by-name/lo/localsend/package.nix       |   3 +-
 pkgs/by-name/lo/localsend/pubspec.lock.json | 284 +++++++++++---------
 4 files changed, 157 insertions(+), 136 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/darwin.nix b/pkgs/by-name/lo/localsend/darwin.nix
index 63ad33468501..a2122935d48f 100644
--- a/pkgs/by-name/lo/localsend/darwin.nix
+++ b/pkgs/by-name/lo/localsend/darwin.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/localsend/localsend/releases/download/v${finalAttrs.version}/LocalSend-${finalAttrs.version}.dmg";
-    hash = "sha256-k6uITCcDoPq9cmEQl7JhbA3vhsQlbOoq3XoP823Xazo=";
+    hash = "sha256-VkV4nMl2KYuJMmfAJfCUXYZzuu07swKiAeuLlpkeQ9Q=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index bcd14e8756f3..77a244233e88 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -32,7 +32,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     owner = "localsend";
     repo = "localsend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AmQVXGMVKLTOZ0HMi05ba/y4TmB56NlNvtGaKYvqt4o=";
+    hash = "sha256-9HDKDdYhiDow71C3xlgkBNnTFKM18QoTa3YADh6Dz88=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
@@ -122,7 +122,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
       inherit (finalAttrs) version src;
       # use the system CA trust store instead of the vendored webpki-roots
       cargoPatches = [ ./native-roots.patch ];
-      cargoHash = "sha256-N3I+9ziS4pEIcRYbjLZ7s7rO5G+9gG1W+3/IJaI1/FA=";
+      cargoHash = "sha256-rzNfQxohrM2Scws/QKsmhEAX8xb/4zrwI3rspzlpvZY=";
       buildAndTestSubdir = "packages/localsend_isolates/rust";
     };
     tests = { inherit (nixosTests) localsend; };
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 688eee01046b..d53d54caa5fc 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -24,7 +24,7 @@
 }:
 let
   pname = "localsend";
-  version = "1.18.0";
+  version = "1.19.0";
 
   meta = {
     description = "Open source cross-platform alternative to AirDrop";
@@ -38,6 +38,7 @@ let
       linsui
       pandapip1
       prince213
+      sachin-sankar
     ];
   };
 in
diff --git a/pkgs/by-name/lo/localsend/pubspec.lock.json b/pkgs/by-name/lo/localsend/pubspec.lock.json
index 9397aa4d52cb..f6161ecc8d3c 100644
--- a/pkgs/by-name/lo/localsend/pubspec.lock.json
+++ b/pkgs/by-name/lo/localsend/pubspec.lock.json
@@ -141,7 +141,7 @@
       "version": "4.1.5"
     },
     "build_runner": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "build_runner",
         "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
@@ -231,7 +231,7 @@
       "version": "4.11.1"
     },
     "collection": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "collection",
         "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
@@ -251,7 +251,7 @@
       "version": "3.0.0"
     },
     "connectivity_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "connectivity_plus",
         "sha256": "762c99f890ca8bf87f7337236f99edd42793843bc6c3631da294a76653a54bd0",
@@ -301,7 +301,7 @@
       "version": "0.3.5+4"
     },
     "crypto": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "crypto",
         "sha256": "c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf",
@@ -321,7 +321,7 @@
       "version": "1.0.2"
     },
     "dart_mappable": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dart_mappable",
         "sha256": "960746478faaa68ed6b9d3c6fd03c87c7b8614e6c33e75fe1b0c6d7a60adcf29",
@@ -331,7 +331,7 @@
       "version": "4.8.0"
     },
     "dart_mappable_builder": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "dart_mappable_builder",
         "sha256": "eb89efebad96bae52333ae4bd6b8fdcfb44c921f8a38f44893f2c72ed15c860c",
@@ -371,17 +371,17 @@
       "version": "0.7.13"
     },
     "desktop_drop": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "desktop_drop",
-        "sha256": "aa1e797255bfbc76f9eb5aa4f61e5b68dbf69962ab1be6495816d2f251bc0d1f",
+        "sha256": "47ded09c85909edfed644fd4cbb5051b040d0aed5c79e7e062ea4b3b7156dbe4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.1"
+      "version": "0.8.4"
     },
     "device_apps": {
-      "dependency": "direct main",
+      "dependency": "direct overridden",
       "description": {
         "path": ".",
         "ref": "5dc7956d938541254d2e175766b3b84ea38bb85b",
@@ -392,7 +392,7 @@
       "version": "2.2.0"
     },
     "device_info_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "device_info_plus",
         "sha256": "b4fed1b2835da9d670d7bed7db79ae2a94b0f5ad6312268158a9b5479abbacdd",
@@ -412,7 +412,7 @@
       "version": "7.0.3"
     },
     "dynamic_color": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dynamic_color",
         "sha256": "43a5a6679649a7731ab860334a5812f2067c2d9ce6452cf069c5e0c25336c17c",
@@ -472,7 +472,7 @@
       "version": "7.0.1"
     },
     "file_picker": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "file_picker",
         "sha256": "29cc1fdb20613876cc7afc529738c1c0f11a9ca159b010edad0c566ac330847e",
@@ -482,7 +482,7 @@
       "version": "11.0.3"
     },
     "file_selector": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "file_selector",
         "sha256": "bd15e43e9268db636b53eeaca9f56324d1622af30e5c34d6e267649758c84d9a",
@@ -572,7 +572,7 @@
       "version": "1.1.1"
     },
     "flex_color_picker": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flex_color_picker",
         "sha256": "a0979dd61f21b634717b98eb4ceaed2bfe009fe020ce8597aaf164b9eeb57aaa",
@@ -592,13 +592,13 @@
       "version": "4.0.1"
     },
     "flutter": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
     "flutter_displaymode": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_displaymode",
         "sha256": "ecd44b1e902b0073b42ff5b55bf283f38e088270724cdbb7f7065ccf54aa60a8",
@@ -628,7 +628,7 @@
       "version": "5.15.0"
     },
     "flutter_gen_runner": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_gen_runner",
         "sha256": "2b0fff517a75a14ed2eff749c1da2d6b8b568e542ad2b1c967356669a4c29bb2",
@@ -638,7 +638,7 @@
       "version": "5.15.0"
     },
     "flutter_lints": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_lints",
         "sha256": "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1",
@@ -648,21 +648,11 @@
       "version": "6.0.0"
     },
     "flutter_localizations": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_markdown": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_markdown",
-        "sha256": "08fb8315236099ff8e90cb87bb2b935e0a724a3af1623000a9cec930468e0f27",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.7.7+1"
-    },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
       "description": {
@@ -696,7 +686,7 @@
       "version": "0.0.0"
     },
     "freezed": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "freezed",
         "sha256": "f23ea33b3863f119b58ed1b586e881a46bd28715ddcc4dbc33104524e3434131",
@@ -706,7 +696,7 @@
       "version": "3.2.5"
     },
     "freezed_annotation": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "freezed_annotation",
         "sha256": "7294967ff0a6d98638e7acb774aac3af2550777accd8149c90af5b014e6d44d8",
@@ -729,14 +719,14 @@
       "dependency": "transitive",
       "description": {
         "name": "gal",
-        "sha256": "f71e79840fe023a21f2f949771375444b6efcd34b9e625d5f4f5504971380a77",
+        "sha256": "5bd6542d6a387b76b50a803ad87573f3f505baea7c7153054f6d8fac7fc46d98",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.3"
+      "version": "3.0.1"
     },
     "glob": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "glob",
         "sha256": "c3f1ee72c96f8f78935e18aa8cecced9ab132419e8625dc187e1c2408efc20de",
@@ -846,7 +836,7 @@
       "version": "4.1.2"
     },
     "image": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "image",
         "sha256": "6300175e00616bbc832e2fc91bfa4d776af5402c81c7151bee6905bb08473c52",
@@ -856,7 +846,7 @@
       "version": "4.9.1"
     },
     "image_picker": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "image_picker",
         "sha256": "d8402284df184bc05f4a2210c6c23983b0720f4cd87cbd05c5390a78af602667",
@@ -946,7 +936,7 @@
       "version": "2.4.1"
     },
     "in_app_purchase": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "in_app_purchase",
         "sha256": "0e9510b80b0074e89ab0a8e0fc901439b779dc9ae575ab8d419253c6e1627716",
@@ -979,14 +969,14 @@
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase_storekit",
-        "sha256": "702a23c3d2ddc177b075d521d264900e82f01663881e4ef3ce17775de298c0e3",
+        "sha256": "9602e249a0e30351f047d5715957f27709ed7b42f631fba8941dcad51489932a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.11"
+      "version": "0.4.11+1"
     },
     "intl": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "intl",
         "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
@@ -1096,7 +1086,7 @@
       "version": "6.1.0"
     },
     "local_hero": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "local_hero",
         "sha256": "5c85451dd51ecd0e8d3656775fac9a6db82f296f200d9931217186d34fed6089",
@@ -1105,17 +1095,8 @@
       "source": "hosted",
       "version": "0.3.0"
     },
-    "localsend_isolates": {
-      "dependency": "direct main",
-      "description": {
-        "path": "../packages/localsend_isolates",
-        "relative": true
-      },
-      "source": "path",
-      "version": "0.0.1"
-    },
     "logging": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "logging",
         "sha256": "c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61",
@@ -1124,15 +1105,15 @@
       "source": "hosted",
       "version": "1.3.0"
     },
-    "markdown": {
+    "marionette_flutter": {
       "dependency": "transitive",
       "description": {
-        "name": "markdown",
-        "sha256": "ee85086ad7698b42522c6ad42fe195f1b9898e4d974a1af4576c1a3a176cada9",
+        "name": "marionette_flutter",
+        "sha256": "f74b192ddd7e486b026203caa35b5a5d0c515de023e73958ba2035531c0a62bf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.3.1"
+      "version": "0.7.0"
     },
     "matcher": {
       "dependency": "transitive",
@@ -1185,7 +1166,7 @@
       "version": "1.17.0"
     },
     "mime": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "mime",
         "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
@@ -1195,7 +1176,7 @@
       "version": "2.0.0"
     },
     "mockito": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "mockito",
         "sha256": "eff30d002f0c8bf073b6f929df4483b543133fcafce056870163587b03f1d422",
@@ -1205,7 +1186,7 @@
       "version": "5.6.4"
     },
     "moform": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "moform",
         "sha256": "6b45d11bf65149a68b6eb19f0ff3d805956d059a254b5ba8ca2267362d6a2717",
@@ -1215,7 +1196,7 @@
       "version": "0.2.11"
     },
     "nanoid2": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "nanoid2",
         "sha256": "35b5048f836652a1d711db0d716bdee59fcaaa4c37792db8b3568da4f7feb2f9",
@@ -1235,7 +1216,7 @@
       "version": "1.0.0"
     },
     "network_info_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "network_info_plus",
         "sha256": "2866dadcbee2709e20d67737a1556f5675b8b0cdcf2c1659ba74bc21bffede4f",
@@ -1284,65 +1265,85 @@
       "source": "hosted",
       "version": "9.5.0"
     },
-    "open_dir": {
-      "dependency": "direct main",
+    "open_file": {
+      "dependency": "transitive",
       "description": {
-        "name": "open_dir",
-        "sha256": "a4884b00e5e5795a9b4b3d582ac6a66e9196795ed760dbc3c63b4837c70c5901",
+        "name": "open_file",
+        "sha256": "4f9b00d42565249ed4346976bc0d57f91303bec391f6b0b217921277cf8e6e4f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2+1"
+      "version": "4.0.0"
     },
-    "open_dir_linux": {
+    "open_file_android": {
       "dependency": "transitive",
       "description": {
-        "name": "open_dir_linux",
-        "sha256": "566cd9e02403971be06af35e1abc8057a4f3f98888c1226042e96a2af333b8bc",
+        "name": "open_file_android",
+        "sha256": "f48a342b0347bf82bebf68c752f5cfce162965ce8449c5ecdafc406d294aa63d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2+1"
+      "version": "1.1.0"
     },
-    "open_dir_macos": {
+    "open_file_ios": {
       "dependency": "transitive",
       "description": {
-        "name": "open_dir_macos",
-        "sha256": "51fdc8c3a06c9d571b599b5901045ada23d1440b24c3052c0a66cf3ee4ac901b",
+        "name": "open_file_ios",
+        "sha256": "0e3e67dcd12f69888128f533cacc092039627dd4f1d7a95a2826b814ae4ea8aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2"
+      "version": "1.1.0"
     },
-    "open_dir_platform_interface": {
+    "open_file_linux": {
       "dependency": "transitive",
       "description": {
-        "name": "open_dir_platform_interface",
-        "sha256": "ca189abb02d8e3320f9b2493b6d58e3a33f393d5eb4ccbbef02e0bc0fd393872",
+        "name": "open_file_linux",
+        "sha256": "efd9c1f9679745cf35a54d21d809a1fe5a1196d4a1353fe2d205ba298ae86dc9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2"
+      "version": "1.1.0"
     },
-    "open_dir_windows": {
+    "open_file_mac": {
       "dependency": "transitive",
       "description": {
-        "name": "open_dir_windows",
-        "sha256": "ec48df32ce61adb6f6cede0330d13b0d89714d2ee2df198f32ecd520e3a5d250",
+        "name": "open_file_mac",
+        "sha256": "1abe00e65f792b9baa1e15fdf4d44af5e813b1696ac307d71535543122a01e30",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2+1"
+      "version": "1.1.0"
     },
-    "open_filex": {
-      "dependency": "direct main",
+    "open_file_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file_platform_interface",
+        "sha256": "dc302e4bd5c1d77acec4240bd0dbc1d9f2ee6882b1ce52bca5298369da7acf12",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
+    "open_file_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file_web",
+        "sha256": "4945221c9ee98a5a6cdf26730fe0fabb3a36c1e423148bff4c32c283079ee532",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
+    "open_file_windows": {
+      "dependency": "transitive",
       "description": {
-        "name": "open_filex",
-        "sha256": "9976da61b6a72302cf3b1efbce259200cd40232643a467aac7370addf94d6900",
+        "name": "open_file_windows",
+        "sha256": "6a97d8f2a5966fb0a7f613a901f1d502f93456f64e8a7519d3204184413aab79",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.7.0"
+      "version": "1.1.0"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1355,7 +1356,7 @@
       "version": "2.2.0"
     },
     "package_info_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "package_info_plus",
         "sha256": "468c26b4254ab01979fa5e4a98cb343ea3631b9acee6f21028997419a80e1a20",
@@ -1375,7 +1376,7 @@
       "version": "3.2.1"
     },
     "pasteboard": {
-      "dependency": "direct main",
+      "dependency": "direct overridden",
       "description": {
         "path": "packages/pasteboard",
         "ref": "58748dae405df5e68a131e4905d48e75d0624be2",
@@ -1386,7 +1387,7 @@
       "version": "0.3.0"
     },
     "path": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "path",
         "sha256": "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5",
@@ -1406,7 +1407,7 @@
       "version": "1.1.0"
     },
     "path_provider": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "path_provider",
         "sha256": "a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825",
@@ -1426,7 +1427,7 @@
       "version": "2.3.1"
     },
     "path_provider_foundation": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
         "sha256": "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699",
@@ -1466,7 +1467,7 @@
       "version": "2.3.0"
     },
     "permission_handler": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "permission_handler",
         "sha256": "fe54465bcc62a4564c6e4db337bbaded6c0c0fa6e10487414436d163114784f6",
@@ -1489,11 +1490,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "70f86e18790e73975ce58d4ae7afc6d7d5c9e30b3e6da1e39a6e3c73b4505f3f",
+        "sha256": "f49cb15a064ea9d974fc7fbb302099353b7b170d07284e86e264561579e5bcf8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.1"
+      "version": "9.6.1"
     },
     "permission_handler_html": {
       "dependency": "transitive",
@@ -1607,7 +1608,7 @@
       "version": "6.5.2"
     },
     "pretty_qr_code": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "pretty_qr_code",
         "sha256": "474f8a4512113fba06f14a6ec9bbf42353b4e651d7a520e3096f2a9b6bbe7a8a",
@@ -1670,24 +1671,24 @@
       "dependency": "transitive",
       "description": {
         "name": "refena",
-        "sha256": "bd609a1015728db75af79df295c44ccf60507f965e0c32b447d67c48816c7d3a",
+        "sha256": "835e762692c85d0358563f720e076d43f6145388fd6884ddeb64f911a00c0078",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.0"
+      "version": "3.5.0"
     },
     "refena_flutter": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "refena_flutter",
-        "sha256": "36417ef3a60c9c134286ab3f8491d98b07f40b2163b994c4a0c905831415a6fc",
+        "sha256": "4c20bfe96552f458ca97ad95a3faf48d77a588eaa6c64fba6a9b184ed5fd83cb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.0"
+      "version": "3.5.0"
     },
     "refena_inspector": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "refena_inspector",
         "sha256": "8fade1bc8a3aacf6333fe5b991f7bf11bd2e083ae6e2e1761a46539cfb181c56",
@@ -1697,7 +1698,7 @@
       "version": "2.1.1"
     },
     "refena_inspector_client": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "refena_inspector_client",
         "sha256": "988e55dd90603126551056a0a9da9662f0574a7bc6b6189586e1ea2205a4d22d",
@@ -1707,7 +1708,7 @@
       "version": "2.1.1"
     },
     "routerino": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "routerino",
         "sha256": "1666d9946cb20e59c1bd9374f8796d90798796f1a7685950371e791dcd1d0e48",
@@ -1726,7 +1727,7 @@
       "version": "0.0.1"
     },
     "screen_retriever": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "screen_retriever",
         "sha256": "ace919117a7520c13a50a6259e60c4a0d4cbe98809468792a91b5c5adada2aa6",
@@ -1786,7 +1787,7 @@
       "version": "0.5.2"
     },
     "share_handler": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "share_handler",
         "sha256": "76575533be04df3fecbebd3c5b5325a8271b5973131f8b8b0ab8490c395a5d37",
@@ -1826,7 +1827,7 @@
       "version": "0.0.6"
     },
     "shared_preferences": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "shared_preferences",
         "sha256": "c3025c5534b01739267eb7d76959bbc25a6d10f6988e1c2a3036940133dd10bf",
@@ -1866,7 +1867,7 @@
       "version": "2.4.1"
     },
     "shared_preferences_platform_interface": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "shared_preferences_platform_interface",
         "sha256": "649dc798a33931919ea356c4305c2d1f81619ea6e92244070b520187b5140ef9",
@@ -1952,7 +1953,7 @@
       "version": "0.0.0"
     },
     "slang": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "slang",
         "sha256": "430749837528bb692b5ee03699fadab90d0d4a6dfbf42aab28e81df8da4c2fb8",
@@ -1962,7 +1963,7 @@
       "version": "4.19.0"
     },
     "slang_build_runner": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "slang_build_runner",
         "sha256": "f2b6c5fc1f5bc41de80b05e95e7d5d03b5c3041082877ce931fc7ba61cd08afe",
@@ -1972,7 +1973,7 @@
       "version": "4.19.0"
     },
     "slang_flutter": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "slang_flutter",
         "sha256": "2348a39432c48d7c890a2a1e3409b9faae3e49f117fe56d390d4236de8d064f4",
@@ -2061,8 +2062,18 @@
       "source": "hosted",
       "version": "1.4.1"
     },
+    "system_date_time_format": {
+      "dependency": "transitive",
+      "description": {
+        "name": "system_date_time_format",
+        "sha256": "ce491f93c7f8340f1763fd304acab53e8f884800c8da71020356258187671196",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
     "system_settings_2": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "system_settings_2",
         "sha256": "8f8d1cb06dce3a0f1e432045dc3b06a311aea92468421bc00dba637a0fdf70f9",
@@ -2082,7 +2093,7 @@
       "version": "1.2.2"
     },
     "test": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "test",
         "sha256": "280d6d890011ca966ad08df7e8a4ddfab0fb3aa49f96ed6de56e3521347a9ae7",
@@ -2122,7 +2133,7 @@
       "version": "2.1.6"
     },
     "tray_manager": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "tray_manager",
         "sha256": "1a659b08baa6e9b91ef8ce16eda37740de398be1c4cf322b8a1ddfef25c68c5a",
@@ -2151,15 +2162,6 @@
       "source": "hosted",
       "version": "1.4.0"
     },
-    "typed_isolates": {
-      "dependency": "transitive",
-      "description": {
-        "path": "../packages/typed_isolates",
-        "relative": true
-      },
-      "source": "path",
-      "version": "1.0.0"
-    },
     "universal_platform": {
       "dependency": "transitive",
       "description": {
@@ -2171,7 +2173,7 @@
       "version": "1.1.0"
     },
     "uri_content": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "uri_content",
         "sha256": "b1de935b89677192282f312188aa07e8f96df91daa735f19f6404aa781b5141e",
@@ -2181,7 +2183,7 @@
       "version": "3.1.1"
     },
     "url_launcher": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "url_launcher",
         "sha256": "f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8",
@@ -2261,7 +2263,7 @@
       "version": "3.1.5"
     },
     "uuid": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "uuid",
         "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
@@ -2371,7 +2373,7 @@
       "version": "15.2.0"
     },
     "wakelock_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "wakelock_plus",
         "sha256": "ddf3db70eaa10c37558ff817519b85d527dbd21034fd5d8e1c2e85f31588f1c1",
@@ -2441,7 +2443,7 @@
       "version": "1.2.1"
     },
     "wechat_assets_picker": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "wechat_assets_picker",
         "sha256": "ccd92f3e8c968e2cbad939bce82b454e798a7669c1e4ab74e871822ce2440b2d",
@@ -2471,7 +2473,7 @@
       "version": "5.15.0"
     },
     "win32_registry": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "win32_registry",
         "sha256": "6f1b564492d0147b330dd794fee8f512cec4977957f310f9951b5f9d83618dae",
@@ -2481,7 +2483,7 @@
       "version": "2.1.0"
     },
     "window_manager": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "window_manager",
         "sha256": "05c231fd7b23d2380f14c5cc10b7b93d60d4fa4a2fb4e0f032de27e44b5560e9",
@@ -2491,7 +2493,7 @@
       "version": "0.5.2"
     },
     "windows_taskbar": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "windows_taskbar",
         "sha256": "204edfdb280a7053febdf50fc9b49b3c007255bd8a83c082d10c174ec6548f33",
@@ -2531,7 +2533,7 @@
       "version": "3.1.3"
     },
     "yaru": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "yaru",
         "sha256": "95e801c52dfda458bcb772baee6b2575c711fd951616a24910d6d30e70f5fb0d",
@@ -2589,6 +2591,24 @@
       },
       "source": "hosted",
       "version": "0.0.4"
+    },
+    "localsend_isolates": {
+      "dependency": "direct main",
+      "description": {
+        "path": "../packages/localsend_isolates",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.0.1"
+    },
+    "typed_isolates": {
+      "dependency": "transitive",
+      "description": {
+        "path": "../packages/typed_isolates",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.0.0"
     }
   },
   "sdks": {
