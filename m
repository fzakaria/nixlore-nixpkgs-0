From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saber: 1.35.0 -> 1.37.1
Date: Mon, 07 Sep 2026 20:32:00 +0000
Message-ID: <561019.patch.0581f579cf25@nixpkgs.nixlore.dev>
In-Reply-To: <561019@nixpkgs.nixlore.dev>
References: <561019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561019/commits/0581f579cf250196511b8e05da7d66110827347d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saber/package.nix             |  13 +-
 pkgs/by-name/sa/saber/pubspec.lock.json       | 594 +++++++++++-------
 .../super_native_extensions/build.dart        |  38 ++
 .../super_native_extensions/default.nix       |  42 +-
 4 files changed, 433 insertions(+), 254 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart

diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index 975a24e829fe..23eb6395065f 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flutter344,
+  flutter347,
   fetchFromGitHub,
   gst_all_1,
   libunwind,
@@ -24,16 +24,16 @@ let
     ln -s ${zlib}/lib $out/lib
   '';
 
-  version = "1.35.0";
+  version = "1.37.1";
 
   src = fetchFromGitHub {
     owner = "saber-notes";
     repo = "saber";
     tag = "v${version}";
-    hash = "sha256-DL05jDZTUFNJE0p1uAm0zWHm85um8bF+OntXuovHueI=";
+    hash = "sha256-Wt9NsYIXlA0z3hJFIiIwM296N7eE8fsZixv0+8pAfrY=";
   };
 in
-flutter344.buildFlutterApplication {
+flutter347.buildFlutterApplication {
   pname = "saber";
   inherit version src;
 
@@ -54,9 +54,10 @@ flutter344.buildFlutterApplication {
   ];
 
   postPatch = ''
-    patchShebangs patches/pre/remove_proprietary_dependencies.sh patches/pre/remove_dev_dependencies.sh
+    patchShebangs patches/pre/remove_permission_handler.sh patches/pre/remove_proprietary_dependencies.sh
+    patches/pre/remove_permission_handler.sh
     patches/pre/remove_proprietary_dependencies.sh
-    patches/pre/remove_dev_dependencies.sh
+    substituteInPlace pubspec.yaml --replace-fail '  golden_screenshot: ^11.1.1' ""
   '';
 
   flutterBuildFlags = [ "--dart-define=DIRTY=false" ];
diff --git a/pkgs/by-name/sa/saber/pubspec.lock.json b/pkgs/by-name/sa/saber/pubspec.lock.json
index 30ef0f80292a..460981d1c95b 100644
--- a/pkgs/by-name/sa/saber/pubspec.lock.json
+++ b/pkgs/by-name/sa/saber/pubspec.lock.json
@@ -10,15 +10,25 @@
       "source": "hosted",
       "version": "1.3.2"
     },
+    "android_file_picker": {
+      "dependency": "direct main",
+      "description": {
+        "name": "android_file_picker",
+        "sha256": "e94229cc41c4bb5fb6a2254146340a8b650664c99b5c93b9001f66c3375d0060",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.1"
+    },
     "animated_vector": {
       "dependency": "transitive",
       "description": {
         "name": "animated_vector",
-        "sha256": "f1beb10e6fcfd8bd15abb788e20345def786d1c7391d7c1426bb2a1f2adf2132",
+        "sha256": "44c09df5b11a8416c49dfd7433cc08714308addda61acdd8b97ea87a7d8e8f76",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.3"
     },
     "animated_vector_annotations": {
       "dependency": "transitive",
@@ -104,11 +114,11 @@
       "dependency": "direct main",
       "description": {
         "name": "background_downloader",
-        "sha256": "aceacec2b2a72ec3a8862ab5895fcbbc71ab33765f3619d57963f3110dd268e3",
+        "sha256": "41173cfbb759c9c41b7ea98372f18e36bcb0add1a0754484e38f17c890cc9fc6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.5"
+      "version": "9.6.4"
     },
     "barcode": {
       "dependency": "transitive",
@@ -154,21 +164,21 @@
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
-        "sha256": "34e4067d30ce212937df995f03b69992eea683539ceeac7f679a1f1eba055b56",
+        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.6"
+      "version": "8.13.0"
     },
     "characters": {
       "dependency": "transitive",
@@ -194,11 +204,11 @@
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
@@ -230,6 +240,26 @@
       "source": "hosted",
       "version": "1.19.1"
     },
+    "connectivity_plus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "connectivity_plus",
+        "sha256": "762c99f890ca8bf87f7337236f99edd42793843bc6c3631da294a76653a54bd0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.3.1"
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
     "convert": {
       "dependency": "transitive",
       "description": {
@@ -244,11 +274,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cross_file",
-        "sha256": "28bb3ae56f117b5aec029d702a90f57d285cd975c3c5c281eaca38dbc47c5937",
+        "sha256": "f141ea4f277af142a0356955707f6556f37b03947d39d55585981a06ca437bd6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.5+2"
+      "version": "0.3.5+5"
     },
     "crypto": {
       "dependency": "direct main",
@@ -304,21 +334,21 @@
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "0ce9b0a839e6dee59a37a623d2fc26a35bbbe6404213e419b0d6411023d62645",
+        "sha256": "a48d5da28e89bd02196e80d81ed8d7954923d00a0f4a68cc20b575038f023383",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.14"
+      "version": "0.7.15"
     },
     "decimal": {
       "dependency": "transitive",
       "description": {
         "name": "decimal",
-        "sha256": "fc706a5618b81e5b367b01dd62621def37abc096f2b46a9bd9068b64c1fa36d0",
+        "sha256": "2c3c8b74f2948066d3f42585477aec9cfc48fefd7a723a4d4274a6c71a5c0df7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.4"
+      "version": "3.2.6"
     },
     "defer_pointer": {
       "dependency": "direct main",
@@ -334,31 +364,31 @@
       "dependency": "transitive",
       "description": {
         "name": "desktop_webview_window",
-        "sha256": "b6fdae2cbf9571879b1761c12f27facaf82e22d0bdc74d049907c2a09a432957",
+        "sha256": "20c3ac0f0404f72a0ce76f6f729f4dc656c04747f42e0a38d9553855b1d6012e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.0"
+      "version": "0.3.2"
     },
     "device_info_plus": {
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "98f28b42168cc509abc92f88518882fd58061ea372d7999aecc424345c7bff6a",
+        "sha256": "ade1c36f8355d6284c98e4a47992ea263887ed3d1acb281e37635dd45f04c4aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.5.0"
+      "version": "13.3.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "device_info_plus_platform_interface",
-        "sha256": "e1ea89119e34903dca74b883d0dd78eb762814f97fb6c76f35e9ff74d261a18f",
+        "sha256": "04b173a92e2d9161dfead145667037c8d834db725ce2e7b942bfe18fd2f45a46",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.3"
+      "version": "8.1.0"
     },
     "diff_match_patch": {
       "dependency": "transitive",
@@ -374,21 +404,21 @@
       "dependency": "direct main",
       "description": {
         "name": "dynamic_color",
-        "sha256": "43a5a6679649a7731ab860334a5812f2067c2d9ce6452cf069c5e0c25336c17c",
+        "sha256": "4aeb76de323e8eb660bab5557d826ad7ebbf1434a598f0c6aa8a11a9696a6757",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.1"
+      "version": "1.9.0"
     },
     "dynamic_yaru": {
       "dependency": "direct main",
       "description": {
         "name": "dynamic_yaru",
-        "sha256": "b748f4b20a29125108888bcd76432abd6abd77360bd444b399a7acd3b4137132",
+        "sha256": "94aff2474bd07f8b2bd200035c38e854cd793bd8e657044290a3eba45920e317",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.0"
+      "version": "0.2.0"
     },
     "dynamite_runtime": {
       "dependency": "transitive",
@@ -414,11 +444,11 @@
       "dependency": "transitive",
       "description": {
         "name": "equatable",
-        "sha256": "3e0141505477fd8ad55d6eb4e7776d3fe8430be8e497ccb1521370c3f21a3e2b",
+        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.8"
+      "version": "2.1.0"
     },
     "fake_async": {
       "dependency": "transitive",
@@ -430,25 +460,25 @@
       "source": "hosted",
       "version": "1.3.3"
     },
-    "fast_image_resizer": {
-      "dependency": "direct main",
+    "ffi": {
+      "dependency": "transitive",
       "description": {
-        "name": "fast_image_resizer",
-        "sha256": "fc63778efab052f3e5f242c80eab1b72ee4753001678e27420050d4d1941564d",
+        "name": "ffi",
+        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2"
+      "version": "2.2.0"
     },
-    "ffi": {
+    "ffi_leak_tracker": {
       "dependency": "transitive",
       "description": {
-        "name": "ffi",
-        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
+        "name": "ffi_leak_tracker",
+        "sha256": "4093d4ef9ca06ffe2786e73bfb25e22aa92112b9bb4ec941f11e3e6b61489a97",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "0.1.2"
     },
     "file": {
       "dependency": "transitive",
@@ -464,21 +494,61 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "f13a03000d942e476bc1ff0a736d2e9de711d2f89a95cd4c1d88f861c3348387",
+        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.2"
+      "version": "13.1.0"
+    },
+    "file_picker_darwin": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_darwin",
+        "sha256": "a5a48960703e7faa880544ef188491f442a93959b6afb5cae57575e5dc836589",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.3.2"
+    },
+    "file_picker_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_linux",
+        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
+    "file_picker_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_platform_interface",
+        "sha256": "336e7168306834a2b68e6168ed768e00d3fabeac23154d5793e277ca9f97cf20",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.2.0"
+    },
+    "file_picker_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_web",
+        "sha256": "a2288008280aabe371aff029466b3405e60838e0a1d714767488c59b926c8b8c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.2.0"
     },
     "file_selector_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_linux",
-        "sha256": "2567f398e06ac72dcf2e98a0c95df2a9edd03c2c2e0cacd4780f20cdf56263a0",
+        "sha256": "da76400e7872ce7637ffdce12749ec24169c25f6195c28372208e65a24bcd2ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.4"
+      "version": "0.9.4+1"
     },
     "file_selector_platform_interface": {
       "dependency": "transitive",
@@ -494,11 +564,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_windows",
-        "sha256": "62197474ae75893a62df75939c777763d39c2bc5f73ce5b88497208bc269abfd",
+        "sha256": "fbefc5fb92c6d3cbe8d284a2cd971b593bb07d2cd6da8557b81a862250b4acec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3+5"
+      "version": "0.9.3+6"
     },
     "fixnum": {
       "dependency": "direct main",
@@ -628,25 +698,15 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_plugin_android_lifecycle": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_plugin_android_lifecycle",
-        "sha256": "3854fe5e3bff0b113c658f260b90c95dea17c92db0f2addeac2e343dd9969785",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.35"
-    },
     "flutter_quill": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_quill",
-        "sha256": "3ee7125b2dd3f3bce3ebdaac722a72f0c8aff3db9aa19053a9d777db12d71c98",
+        "sha256": "1f773f5f75e2628d80361c2c840c592791a0a157ebd587c9e37cf2cb8b8519b7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.5.1"
+      "version": "11.6.0"
     },
     "flutter_quill_delta_from_html": {
       "dependency": "transitive",
@@ -662,41 +722,41 @@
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
-        "sha256": "a5f35ddab43cf5c8215d2feb4ce1957851f28c5c37e6f04335066a0602087bf5",
+        "sha256": "caa75bd78f017422912e3a904933113b2428eb79f981ac37acd2dd2a700458ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.1"
+      "version": "3.0.3"
     },
     "flutter_secure_storage_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_platform_interface",
-        "sha256": "8ceea1223bee3c6ac1a22dabd8feefc550e4729b3675de4b5900f55afcb435d6",
+        "sha256": "64951127f001f546891c86f414972bf49ef2c4c8a4c92c65f5790cc0c9100045",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.1.1"
     },
     "flutter_secure_storage_web": {
       "dependency": "transitive",
@@ -712,11 +772,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_windows",
-        "sha256": "3b7c8e068875dfd46719ff57c90d8c459c87f2302ed6b00ff006b3c9fcad1613",
+        "sha256": "471951813a97006d899db4948acc654a4f28c440083ea08178935ce20b173ec1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.2.2"
     },
     "flutter_sharing_intent": {
       "dependency": "direct main",
@@ -769,11 +829,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_web_auth_2",
-        "sha256": "8f9303471dcd96670878c9b7c0c4e14c37595b2add67465f6a868f17a5872dfc",
+        "sha256": "a7655829251ee63aae64a748f8512f36670d8eba4657b0055cdf5ef304a9d164",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.3"
+      "version": "5.1.0"
     },
     "flutter_web_auth_2_platform_interface": {
       "dependency": "transitive",
@@ -811,11 +871,11 @@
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
     "globbing": {
       "dependency": "transitive",
@@ -831,21 +891,21 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "5922b2861e2235a3504896f0d6fa07d84141b480cf52eecd2f42cd25585a9e8a",
+        "sha256": "d7a3576cb312649eaa51f2356450aed686085fb58fcdebda5b359aa951eef7ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "17.3.0"
+      "version": "17.5.0"
     },
     "golden_screenshot": {
       "dependency": "direct dev",
       "description": {
         "name": "golden_screenshot",
-        "sha256": "c3ebae338a174bc4e6c20c19201002b839da38948e853ae3965bacb694e3b2d5",
+        "sha256": "90558df15c9ac111a8f8d1867b6e241cad89892ce83a822264e9a580fb58cd99",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.1"
+      "version": "11.1.1"
     },
     "gsettings": {
       "dependency": "transitive",
@@ -871,21 +931,21 @@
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
       "dependency": "transitive",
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
@@ -921,11 +981,11 @@
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "f9881ff4998044947ec38d098bc7c8316ae1186fa786eddffdb867b9bc94dfce",
+        "sha256": "0be525eb917b032c7c9c980597c508a255814a858bd8d9abfc9c57e04f3ebf89",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.10.2"
     },
     "ini": {
       "dependency": "transitive",
@@ -957,31 +1017,41 @@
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
     "irondash_engine_context": {
       "dependency": "transitive",
       "description": {
         "name": "irondash_engine_context",
-        "sha256": "2bb0bc13dfda9f5aaef8dde06ecc5feb1379f5bb387d59716d799554f3f305d7",
+        "sha256": "eccd423b2e6b821338fc3c0bf4d12192cff7a4a3f5c66c6abc704f25aa3886b1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.5"
+      "version": "0.6.0-dev.0"
     },
     "irondash_message_channel": {
       "dependency": "transitive",
       "description": {
         "name": "irondash_message_channel",
-        "sha256": "b4101669776509c76133b8917ab8cfc704d3ad92a8c450b92934dd8884a2f060",
+        "sha256": "247e07d6b8694d9fd2c372832a6c5ef057298aa9a52ed4d74861c064096ee1ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.0"
+      "version": "0.8.0-dev.0"
+    },
+    "is_ios_simulator": {
+      "dependency": "transitive",
+      "description": {
+        "name": "is_ios_simulator",
+        "sha256": "01321f4f778ec931b5abc216e6922dccf51e3c5db8aef72b3874f6b4c5447374",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
     },
     "jni": {
       "dependency": "transitive",
@@ -1097,11 +1167,11 @@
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
@@ -1117,11 +1187,11 @@
       "dependency": "direct main",
       "description": {
         "name": "material_symbols_icons",
-        "sha256": "10a74aaa9e566c92f8aa14809d2dd78156fb93743348ebffec0345c38eb35706",
+        "sha256": "bd513edc2bc9b034108d5518c48cf5cebbb67d0653728cc452368cb27ca80bb0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2928.1"
+      "version": "4.2960.0"
     },
     "matrix4_transform": {
       "dependency": "transitive",
@@ -1137,21 +1207,21 @@
       "dependency": "direct main",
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
     "mutex": {
       "dependency": "direct main",
@@ -1163,6 +1233,16 @@
       "source": "hosted",
       "version": "3.1.0"
     },
+    "native_toolchain_rust": {
+      "dependency": "direct overridden",
+      "description": {
+        "name": "native_toolchain_rust",
+        "sha256": "faa57d2258a3b0fd2a634054f54e4496c9fcbd971977e7d2b7e6916d56892857",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.4+0"
+    },
     "nested": {
       "dependency": "transitive",
       "description": {
@@ -1183,25 +1263,35 @@
       "source": "hosted",
       "version": "9.0.0"
     },
+    "nm": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nm",
+        "sha256": "2c9aae4127bdc8993206464fcc063611e0e36e72018696cd9631023a31b24254",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.0"
+    },
     "objective_c": {
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "6cb691c686fa2838c6deb34980d426145c2a5d537491cb83d463c33cdbc726ed",
+        "sha256": "b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.1"
+      "version": "9.5.0"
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
     },
     "onyxsdk_pen": {
       "dependency": "direct main",
@@ -1306,21 +1396,21 @@
       "dependency": "transitive",
       "description": {
         "name": "package_info_plus",
-        "sha256": "468c26b4254ab01979fa5e4a98cb343ea3631b9acee6f21028997419a80e1a20",
+        "sha256": "73ef2cd5c11a7548f9b7f6fc2a4f6113de2e64aa2a70de63feede95548822908",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.0.1"
+      "version": "10.2.2"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "package_info_plus_platform_interface",
-        "sha256": "202a487f08836a592a6bd4f901ac69b3a8f146af552bbd14407b6b41e1c3f086",
+        "sha256": "db762cb2f4f25ee60fb6359773861b0f199e00b90d237bd85a76a1e806b46ef4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.1"
+      "version": "4.1.0"
     },
     "packages_extensions": {
       "dependency": "transitive",
@@ -1366,11 +1456,11 @@
       "dependency": "direct main",
       "description": {
         "name": "path_provider",
-        "sha256": "50c5dd5b6e1aaf6fb3a78b33f6aa3afca52bf903a8a5298f53101fdaee55bbcd",
+        "sha256": "a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.5"
+      "version": "2.1.6"
     },
     "path_provider_android": {
       "dependency": "transitive",
@@ -1396,21 +1486,21 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_linux",
-        "sha256": "f7a1fe3a634fe7734c8d3f2766ad746ae2a2884abe22e241a8b301bf5cac3279",
+        "sha256": "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.1"
+      "version": "2.2.2"
     },
     "path_provider_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_platform_interface",
-        "sha256": "88f5779f72ba699763fa3a3b06aa4bf6de76c8e5de842cf6f29e2e06476c2334",
+        "sha256": "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.1.3"
     },
     "path_provider_windows": {
       "dependency": "transitive",
@@ -1466,31 +1556,31 @@
       "dependency": "transitive",
       "description": {
         "name": "pdfium_flutter",
-        "sha256": "420ba8e7673b54da387ceeeb18a72c8bc6e4452128dbb391dca900c748f9e9ba",
+        "sha256": "0b115c0917aef9cf6bb9c4d47d0efc61d97f44844cd76287c921f997c26cf15d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.3"
     },
     "pdfrx": {
       "dependency": "direct main",
       "description": {
         "name": "pdfrx",
-        "sha256": "e0ca318004c3f32144db8e74fa612abb80ebe79004677293af74ed9af119f47f",
+        "sha256": "85a87117ae6358e0ef2cc90d4db9f5e689eabbd7f19ab98c97164584d0be4a4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4"
+      "version": "2.4.8"
     },
     "pdfrx_engine": {
       "dependency": "transitive",
       "description": {
         "name": "pdfrx_engine",
-        "sha256": "89865e158ced818690ab207a13a34a65803cd67ee1bec9f5f87838eb5a79600b",
+        "sha256": "4399846809a75aed03881d8b8a19e5e70addd4b46b22fd94a0effd8859258f07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.3"
+      "version": "0.4.7"
     },
     "perfect_freehand": {
       "dependency": "direct main",
@@ -1506,71 +1596,71 @@
       "dependency": "direct main",
       "description": {
         "name": "permission_handler",
-        "sha256": "fe54465bcc62a4564c6e4db337bbaded6c0c0fa6e10487414436d163114784f6",
+        "sha256": "e6bcecadfe40df6b888141f23cbaf6ba6c3da49fb33f6ff887d060dd48544fbd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.0.3"
+      "version": "13.0.2"
     },
     "permission_handler_android": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_android",
-        "sha256": "1e3bc410ca1bf84662104b100eb126e066cb55791b7451307f9708d4007350e6",
+        "sha256": "b1ce660f4d0dcaffdf2605a19544c129fb5adda4e6fd039992ae356c4e437039",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.0.1"
+      "version": "14.1.0"
     },
     "permission_handler_apple": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "79dfa1df734798aa3cfdad166d3a3698c206d8813de13516ea1071b5d7e2f420",
+        "sha256": "066bbbc60031b63b916a3871e7bb4b6a8c5e7cec8146dafec53d1da304eff0a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.10"
+      "version": "9.6.2"
     },
     "permission_handler_html": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_html",
-        "sha256": "38f000e83355abb3392140f6bc3030660cfaef189e1f87824facb76300b4ff24",
+        "sha256": "6ea98b3f17f60d3b527f2647ed2ab4dc0f6bfe25b22cb1c363f5d8f62252f6ac",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.3+5"
+      "version": "0.1.4+1"
     },
     "permission_handler_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_platform_interface",
-        "sha256": "eb99b295153abce5d683cac8c02e22faab63e50679b937fa1bf67d58bb282878",
+        "sha256": "ed86a61c190258fdd65de395ea0632822e3415c1faec38eae0c31b479c28a531",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.4.1"
     },
     "permission_handler_windows": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_windows",
-        "sha256": "1a790728016f79a41216d88672dbc5df30e686e811ad4e698bfc51f76ad91f1e",
+        "sha256": "caeae01858a0a7d2df67a445ac98e1ad95e55a0e77c73044f4e9b1c8c2289cbd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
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
     "pixel_snap": {
       "dependency": "transitive",
@@ -1586,11 +1676,11 @@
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
     "platform_linux": {
       "dependency": "transitive",
@@ -1626,21 +1716,21 @@
       "dependency": "direct main",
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
     "posix": {
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "185ef7606574f789b40f289c233efa52e96dead518aed988e040a10737febb07",
+        "sha256": "bc1bad54ad2b735816e31f8d4600cfde6c7839975085ddfbca48b6c9f7c4044e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.0"
+      "version": "6.5.2"
     },
     "power_extensions": {
       "dependency": "transitive",
@@ -1666,11 +1756,11 @@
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
     "properties": {
       "dependency": "transitive",
@@ -1696,11 +1786,11 @@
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
     "qr": {
       "dependency": "transitive",
@@ -1716,34 +1806,34 @@
       "dependency": "transitive",
       "description": {
         "name": "quill_native_bridge",
-        "sha256": "76a16512e398e84216f3f659f7cb18a89ec1e141ea908e954652b4ce6cf15b18",
+        "sha256": "53c7ee4e900ce63fcf566391c5c20a939890cfcf000486d325f451869d23a281",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.1.0"
+      "version": "11.2.0"
     },
     "quill_native_bridge_android": {
       "dependency": "transitive",
       "description": {
         "name": "quill_native_bridge_android",
-        "sha256": "b75c7e6ede362a7007f545118e756b1f19053994144ec9eda932ce5e54a57569",
+        "sha256": "763f2066d252a10c04cc66add7b7fa967bae8d25aefcd180d5ac808f5af4d143",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.1+2"
+      "version": "0.0.2"
     },
     "quill_native_bridge_ios": {
       "dependency": "transitive",
       "description": {
         "name": "quill_native_bridge_ios",
-        "sha256": "d23de3cd7724d482fe2b514617f8eedc8f296e120fb297368917ac3b59d8099f",
+        "sha256": "31f9a0a955f85fbcd2576fdb6feb1879c70d770980d7f0118b7f2c0621c6b745",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.1"
+      "version": "0.0.3"
     },
     "quill_native_bridge_linux": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "quill_native_bridge_linux",
         "sha256": "310ba83ed5bc049033224e9be1e9433d9000e2ad1357c47ece9c0fbc61f4ecad",
@@ -1786,11 +1876,11 @@
       "dependency": "transitive",
       "description": {
         "name": "quill_native_bridge_windows",
-        "sha256": "3f96ced19e3206ddf4f6f7dde3eb16bdd05e10294964009ea3a806d995aa7caa",
+        "sha256": "a23cd4d0d4477188d2dd4bc6db886fe5cb27e2d555b94434bc2b471d5d7558f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.2"
+      "version": "0.1.1"
     },
     "quiver": {
       "dependency": "transitive",
@@ -1816,11 +1906,11 @@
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
     "regexed_validator": {
       "dependency": "direct main",
@@ -1865,51 +1955,51 @@
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever",
-        "sha256": "42cc3b402a0f67d2455a0d067553d0f13453f6a008d98eababf8b63958d506bd",
+        "sha256": "ace919117a7520c13a50a6259e60c4a0d4cbe98809468792a91b5c5adada2aa6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
     },
     "screen_retriever_linux": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_linux",
-        "sha256": "2a476f1a5538065bc5badf376cfdc83d6ecf07d77eb2391b9c2bff5a76970048",
+        "sha256": "7b52006a5ceae1f3d5af7f77188c3290d6e7d8ded16d99809bea84967c65c257",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
     },
     "screen_retriever_macos": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_macos",
-        "sha256": "b5abb900fcb86614ff10b738b34e37b9e1d03b0447280668e2bc8a98bdc7bd59",
+        "sha256": "a1489b99cce597c45a54b9aae1cd94c8d4705353b7e0bb2457a6e4de44e0ad8a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
     },
     "screen_retriever_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_platform_interface",
-        "sha256": "3af22d926bedf20c2caa308eea376776451a3af125919ce072e56525fded8901",
+        "sha256": "94a5535277510a63184ca178ce12a1449bc0b38618879aa1c18bf57369c5064a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
     },
     "screen_retriever_windows": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_windows",
-        "sha256": "c44b38a4c4bab34af259180a70a4eee1e29384e7b82e627c9faa68afcdab2e73",
+        "sha256": "dafc6922b0bfbf1d48cf3ccbf519b4fff47bdcb820da1728ea6db675fecc9324",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.2"
     },
     "screenshot": {
       "dependency": "direct main",
@@ -1925,11 +2015,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sentry",
-        "sha256": "3311f89e0c964c4df5f65670348c8a11744c94ae2b57032c947cfb26bfd03ef0",
+        "sha256": "40a247686af64e497df29ab0de1303a20ca55a2e3c7c7e39b989fac47dcadf84",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.22.0"
+      "version": "9.30.1"
     },
     "sentry_dart_plugin": {
       "dependency": "direct dev",
@@ -1945,21 +2035,21 @@
       "dependency": "direct main",
       "description": {
         "name": "sentry_flutter",
-        "sha256": "efd3bebd7962438d0ecbe5c7b530de012e2e8efe14ef838b89195d7c2bb3f66c",
+        "sha256": "bdd8897b38ce31185c42ed910628059c4eccbc0b0641213e8d1c63e2fda3f5a3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.22.0"
+      "version": "9.30.1"
     },
     "sentry_logging": {
       "dependency": "direct main",
       "description": {
         "name": "sentry_logging",
-        "sha256": "62ace60242269eea62affbbe2ce863f9d8e4b28a41eca4dbc300f21b453700df",
+        "sha256": "8c777f534492e1ee32dab3448a8e08799b775a916f2f1fb384e5413ba9c58477",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.22.0"
+      "version": "9.30.1"
     },
     "serial_csv": {
       "dependency": "transitive",
@@ -1975,51 +2065,51 @@
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "223873d106614442ea6f20db5a038685cc5b32a2fba81cdecaefbbae0523f7fa",
+        "sha256": "db40767f130189d53f3ae8a6393c217ff4a492da1baff718a9873679c0c00224",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.0.2"
+      "version": "13.3.1"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "share_plus_platform_interface",
-        "sha256": "88023e53a13429bd65d8e85e11a9b484f49d4c190abbd96c7932b74d6927cc9a",
+        "sha256": "365ef7379fc22507256adda3385152942ffce08935452bc972c2e52a0bebae41",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.0"
+      "version": "7.2.0"
     },
     "shared_preferences": {
       "dependency": "transitive",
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
-        "sha256": "93ae5884a9df5d3bb696825bceb3a17590754548b5d740eba51500afc8d088f5",
+        "sha256": "1e12aafe408aa50da80edfd679a2a6bf63ba7ab37c7fa98286da459a757b3399",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.26"
+      "version": "2.4.28"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "4e7eaffc2b17ba398759f1151415869a34771ba11ebbccd1b0145472a619a64f",
+        "sha256": "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.6"
+      "version": "2.5.7"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -2071,21 +2161,21 @@
       "dependency": "direct main",
       "description": {
         "name": "slang",
-        "sha256": "fe12e1eeb1fae0dd8e4e453ef6bb39dabb1fa2460a33ebfcdd3f84c8748d28b6",
+        "sha256": "6091c2b4cd9f663080ede24fde6bcb9ee43f9fad1f9eaa66e2801eee47684e24",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.16.0"
+      "version": "4.19.2"
     },
     "slang_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "slang_flutter",
-        "sha256": "ee9dbb86bc58994eb0a5cd5f17de484daa70e7224c62cc69b8620065b213dc73",
+        "sha256": "2348a39432c48d7c890a2a1e3409b9faae3e49f117fe56d390d4236de8d064f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.16.0"
+      "version": "4.19.0"
     },
     "source_span": {
       "dependency": "transitive",
@@ -2101,11 +2191,11 @@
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
     "stow": {
       "dependency": "direct main",
@@ -2141,11 +2231,11 @@
       "dependency": "direct main",
       "description": {
         "name": "stow_secure",
-        "sha256": "cb65b475d626b83e91bdd92d760912867efd0f361c55ef9fa1e3fa64ae5bf93b",
+        "sha256": "d8bff86b36ce8fcbc6dfa18a49d20e8316e2f74bac3fd3b00c701372a498a344",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "0.7.0"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -2171,21 +2261,21 @@
       "dependency": "direct main",
       "description": {
         "name": "super_clipboard",
-        "sha256": "e73f3bb7e66cc9260efa1dc507f979138e7e106c3521e2dda2d0311f6d728a16",
+        "sha256": "9c6a698aa85258a9860123a30802ad5a5c82852008244c5e6c4f589559298da2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1"
+      "version": "0.10.0-dev.2"
     },
     "super_native_extensions": {
       "dependency": "transitive",
       "description": {
         "name": "super_native_extensions",
-        "sha256": "b9611dcb68f1047d6f3ef11af25e4e68a21b1a705bbcc3eb8cb4e9f5c3148569",
+        "sha256": "cb633ce1150acb2c43e3457f2659a06a77f620f125bf73e15b9217483faf9ec3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1"
+      "version": "0.10.0-dev.2"
     },
     "sync_http": {
       "dependency": "transitive",
@@ -2201,11 +2291,11 @@
       "dependency": "transitive",
       "description": {
         "name": "synchronized",
-        "sha256": "93b153dcb6a26dcddee6ca087dd634b53e38c10b5aa163e8e49501a776456153",
+        "sha256": "b3d516dbd3757ff2a458735e4f6cbac9ff261f576f6e87bcb17feabb39e657c5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.1"
+      "version": "3.5.0"
     },
     "system_info2": {
       "dependency": "transitive",
@@ -2231,11 +2321,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
+        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.12"
     },
     "timezone": {
       "dependency": "transitive",
@@ -2247,6 +2337,16 @@
       "source": "hosted",
       "version": "0.10.1"
     },
+    "toml": {
+      "dependency": "transitive",
+      "description": {
+        "name": "toml",
+        "sha256": "35a35f782228656a2af31e8c73d1353cc4ef3d683fd68af1111b44631879c05e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.18.0"
+    },
     "typed_data": {
       "dependency": "transitive",
       "description": {
@@ -2281,51 +2381,51 @@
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
@@ -2351,31 +2451,31 @@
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
       "description": {
         "name": "uuid",
-        "sha256": "1fef9e8e11e2991bb773070d4656b7bd5d850967a2456cfc83cf47925ba79489",
+        "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.3"
+      "version": "4.6.0"
     },
     "vector_graphics": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "2306c03da2ba81724afeb589c351ebbc0aa7d86005925be8f8735856dbe5e42d",
+        "sha256": "9d0e3b9cb16542ad660daee871e726a10d13a93b7b5391677c3160e8f5e83935",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.2"
+      "version": "1.2.3"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2391,21 +2491,21 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "7ee12e6dffe0fc8e755179d6d91b3b34f5924223fc104d85572ef9180d73d172",
+        "sha256": "a8e2c19796144da2f81bcc96dad1bb19c4677b561c452081b97ee737b9faed65",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.5"
+      "version": "1.3.2"
     },
     "vector_math": {
       "dependency": "direct main",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "92b9910f66ed1057fd4da7b040ae7c74cafacf885bdc81be496928d5049b032d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.4.3"
     },
     "version": {
       "dependency": "transitive",
@@ -2421,11 +2521,11 @@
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
@@ -2451,41 +2551,41 @@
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
       "description": {
         "name": "win32",
-        "sha256": "d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e",
+        "sha256": "a0b93865d5644f11cf6a8c3f6db909f1ec168958b5805f6cc684adea957cd63d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.15.0"
+      "version": "6.4.0"
     },
     "win32_registry": {
       "dependency": "transitive",
       "description": {
         "name": "win32_registry",
-        "sha256": "6f1b564492d0147b330dd794fee8f512cec4977957f310f9951b5f9d83618dae",
+        "sha256": "73b1d78920a9d6e03f8b4e43e612b87bf3152a0e5c5e5150267762b7c4116904",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "3.0.3"
     },
     "window_manager": {
       "dependency": "direct main",
       "description": {
         "name": "window_manager",
-        "sha256": "7eb6d6c4164ec08e1bf978d6e733f3cebe792e2a23fb07cbca25c2872bfdbdcd",
+        "sha256": "05c231fd7b23d2380f14c5cc10b7b93d60d4fa4a2fb4e0f032de27e44b5560e9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.1"
+      "version": "0.5.2"
     },
     "window_to_front": {
       "dependency": "transitive",
@@ -2497,6 +2597,16 @@
       "source": "hosted",
       "version": "0.0.4"
     },
+    "windows_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "windows_file_picker",
+        "sha256": "18452aa293de3b6961c6d05b0e71b4be7bb90c67635abdd3aa5c4e75dd875072",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.1"
+    },
     "worker_manager": {
       "dependency": "direct main",
       "description": {
@@ -2511,41 +2621,61 @@
       "dependency": "direct main",
       "description": {
         "name": "workmanager",
-        "sha256": "065673b2a465865183093806925419d311a9a5e0995aa74ccf8920fd695e2d10",
+        "sha256": "96b09a4a852ec487d29371f27031dab80ce2e260911e2dbe0f904951e22a3956",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.0+3"
+      "version": "0.10.10"
     },
     "workmanager_android": {
       "dependency": "transitive",
       "description": {
         "name": "workmanager_android",
-        "sha256": "9ae744db4ef891f5fcd2fb8671fccc712f4f96489a487a1411e0c8675e5e8cb7",
+        "sha256": "ffe8aa061885370c9363f7ae2d2196d31855217c58e7b15899d915d36c768c4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.0+2"
+      "version": "0.10.9"
     },
     "workmanager_apple": {
       "dependency": "transitive",
       "description": {
         "name": "workmanager_apple",
-        "sha256": "1cc12ae3cbf5535e72f7ba4fde0c12dd11b757caf493a28e22d684052701f2ca",
+        "sha256": "9e0ca0b857df986b37ca964ffa3b21990e1bc0f7935356a9706b47e5b71a7524",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.11"
+    },
+    "workmanager_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager_linux",
+        "sha256": "7d8520e1103b910a43d8bafe37ec2415f4c7c148afcb1eee0ec73ae67b4cdd22",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1+2"
+      "version": "0.1.1+1"
     },
     "workmanager_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "workmanager_platform_interface",
-        "sha256": "f40422f10b970c67abb84230b44da22b075147637532ac501729256fcea10a47",
+        "sha256": "a1022dca1284d64ba8bbe046edc9089cc5158b3d0e2cf9f68c7cde2fbf89746c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.10.5"
+    },
+    "workmanager_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager_web",
+        "sha256": "2ac481ade599bdd957ee2891be09a0c34be87923a2c3ca4dfe36add6fc735ffd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1+1"
+      "version": "0.2.0"
     },
     "xdg_directories": {
       "dependency": "transitive",
@@ -2581,11 +2711,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "yaml",
-        "sha256": "b9da305ac7c39faa3f030eccd175340f968459dae4af175130b3fc47e40d76ce",
+        "sha256": "f67cdd8e07d3c6329146aaef1ba043542b3134c12489f553ca9a7435d1068aea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.3"
+      "version": "3.1.4"
     },
     "yaru": {
       "dependency": "direct main",
@@ -2649,7 +2779,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": ">=3.44.0"
+    "dart": ">=3.13.0 <4.0.0",
+    "flutter": ">=3.47.0"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart
new file mode 100644
index 000000000000..ce816db9495b
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart
@@ -0,0 +1,38 @@
+import 'dart:io';
+
+import 'package:code_assets/code_assets.dart';
+import 'package:hooks/hooks.dart';
+
+const _assetName = 'super_native_extensions_native';
+const _rustLib = '@rust-lib@';
+
+void main(List<String> args) async {
+  await build(args, (input, output) async {
+    if (!input.config.buildCodeAssets) return;
+
+    final fileName = switch (input.config.code.targetOS) {
+      OS.windows => 'super_native_extensions_native.dll',
+      OS.macOS || OS.iOS => 'libsuper_native_extensions_native.dylib',
+      _ => 'libsuper_native_extensions_native.so',
+    };
+    final outputFile = input.outputDirectory.resolve(fileName);
+
+    final source = File(_rustLib);
+    if (!await source.exists()) {
+      throw Exception(
+        'nixpkgs super_native_extensions rust library not found at $_rustLib',
+      );
+    }
+    await File.fromUri(outputFile).parent.create(recursive: true);
+    await File.fromUri(outputFile).writeAsBytes(await source.readAsBytes());
+
+    output.assets.code.add(
+      CodeAsset(
+        package: input.packageName,
+        name: _assetName,
+        linkMode: DynamicLoadingBundled(),
+        file: outputFile,
+      ),
+    );
+  });
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
index d1fd067aa7e0..2b93fe014c2e 100644
--- a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
@@ -20,11 +20,7 @@ let
     unpackPhase = ''
       runHook preUnpack
 
-      if [ -d $src/super_native_extensions ]; then
-        cp -r $src/super_native_extensions ${src.name}
-      else
-        cp -r $src ${src.name}
-      fi
+      cp -r $src/${src.passthru.packageRoot} ${src.name}
       chmod -R u+w -- "$sourceRoot"
 
       runHook postUnpack
@@ -34,6 +30,7 @@ let
 
     cargoHash =
       rec {
+        _0_10_0-dev_2 = "sha256-PbmAtRQpUJjWTsIVao87ywNCAGiZCB2Np6Ig7yh6c5Y=";
         _0_9_1 = _0_9_0-dev_6;
         _0_9_0-dev_6 = "sha256-1yJIbBxScmkCwy/e+/z2cYA8qQBfT0yoIBmOSPVd4h4=";
         _0_9_0-dev_5 = _0_8_22;
@@ -61,7 +58,11 @@ let
       gtk3
     ];
 
-    passthru.libraryPath = "lib/libsuper_native_extensions.so";
+    passthru.libraryPath =
+      if lib.versionAtLeast (lib.versions.majorMinor version) "0.10" then
+        "lib/libsuper_native_extensions_native.so"
+      else
+        "lib/libsuper_native_extensions.so";
   };
 
   fakeCargokitCmake = writeText "FakeCargokit.cmake" ''
@@ -77,20 +78,29 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  strictDeps = true;
+  postPatch = ''
+    pushd ${src.passthru.packageRoot}
+  ''
+  + (
+    if lib.versionAtLeast (lib.versions.majorMinor version) "0.10" then
+      ''
+        substitute ${./build.dart} hook/build.dart \
+          --replace-fail "@rust-lib@" "${rustDep}/${rustDep.passthru.libraryPath}"
+      ''
+    else
+      ''
+        chmod +rwx cargokit/cmake/cargokit.cmake
+        cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
+      ''
+  )
+  + ''
+    popd
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    cp -r "$src" "$out"
-    if [ -d $out/super_native_extensions ]; then
-      pushd $out/super_native_extensions
-    else
-      pushd $out
-    fi
-    chmod +rwx cargokit/cmake/cargokit.cmake
-    cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
-    popd
+    cp -r . "$out"
 
     runHook postInstall
   '';
