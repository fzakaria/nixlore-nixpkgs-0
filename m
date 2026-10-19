From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fluffychat: 2.9.4 -> 2.11.1
Date: Mon, 19 Oct 2026 12:45:01 +0000
Message-ID: <575985.patch.c0b1a1480495@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985/commits/c0b1a14804954b92af2b0e4a2cb4e56d06e01172
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to upgrade to flutter 3.47

this also includes the previous work on flutter source builders, making
sure fluffychat compiles with no error at all, and all functionality
included :) (...at least on linux...)
---
 pkgs/by-name/fl/fluffychat/package.nix        |  40 +-
 pkgs/by-name/fl/fluffychat/pubspec.lock.json  | 512 +++++++++++++-----
 .../flutter_webrtc/libwebrtc-info.json        |   7 +
 3 files changed, 432 insertions(+), 127 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 21eec12344de..0c364f2bc939 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -2,29 +2,30 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  flutter344,
+  flutter347,
   imagemagick,
   webkitgtk_4_1,
   copyDesktopItems,
   makeDesktopItem,
   callPackage,
-  vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter344; },
+  vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter347; },
   targetFlutterPlatform ? "linux",
 }:
 
 let
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 in
-flutter344.buildFlutterApplication (
+flutter347.buildFlutterApplication (
+  finalAttrs:
   rec {
     pname = "fluffychat-${targetFlutterPlatform}";
-    version = "2.9.4";
+    version = "2.11.1";
 
     src = fetchFromGitHub {
       owner = "krille-chan";
       repo = "fluffychat";
       tag = "v${version}";
-      hash = "sha256-nL0zyOg3pXbgg9hkXzq6B2igmUQ5jkTVlVi7k8TLggA=";
+      hash = "sha256-l0NyKVjZvbvQNriouAA4FwhLD64L5OE1RJssqPRXcto=";
     };
 
     inherit pubspecLock;
@@ -71,6 +72,33 @@ flutter344.buildFlutterApplication (
       })
     ];
 
+    customSourceBuilders = lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
+      native_toolchain_cmake =
+        { version, src, ... }:
+        stdenv.mkDerivation {
+          pname = "native_toolchain_cmake";
+          inherit version src;
+          inherit (src) passthru;
+
+          postPatch = ''
+            substituteInPlace cmake/aarch64-linux-gnu.toolchain.cmake \
+              --replace-fail "aarch64-linux-gnu-gcc" "gcc"
+
+            substituteInPlace cmake/aarch64-linux-gnu.toolchain.cmake \
+              --replace-fail "aarch64-linux-gnu-g++" "g++"
+          '';
+
+          installPhase = ''
+            runHook preInstall
+
+            mkdir $out
+            cp -r ./* $out/
+
+            runHook postInstall
+          '';
+        };
+    };
+
     postPatch = ''
       substituteInPlace linux/CMakeLists.txt \
         --replace-fail \
@@ -87,7 +115,7 @@ flutter344.buildFlutterApplication (
   }
   // lib.optionalAttrs (targetFlutterPlatform == "web") {
     preBuild = ''
-      cp -r ${vodozemac-wasm}/* ./assets/vodozemac/
+      cp -r ${vodozemac-wasm} -T ./assets/vodozemac/${finalAttrs.finalPackage.pubspecLock.dependencyVersions.flutter_vodozemac}
     '';
   }
 )
diff --git a/pkgs/by-name/fl/fluffychat/pubspec.lock.json b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
index 38161ca53e9f..d5826aa58853 100644
--- a/pkgs/by-name/fl/fluffychat/pubspec.lock.json
+++ b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
@@ -40,6 +40,16 @@
       "source": "hosted",
       "version": "0.14.5"
     },
+    "android_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "android_file_picker",
+        "sha256": "14ab27769b54c48d5a8a71aa9858372b7a3ae77572ea0a8aee744643c5d8c53d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
     "ansicolor": {
       "dependency": "transitive",
       "description": {
@@ -54,11 +64,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
+        "sha256": "0d58d1fa1fddf6588251ccf2819f3fb3b6d0452c1b2813ac7413a05592bfbefe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.9"
+      "version": "4.5.2"
     },
     "args": {
       "dependency": "transitive",
@@ -70,6 +80,16 @@
       "source": "hosted",
       "version": "2.7.0"
     },
+    "asn1lib": {
+      "dependency": "transitive",
+      "description": {
+        "name": "asn1lib",
+        "sha256": "9a8f69025044eb466b9b60ef3bc3ac99b4dc6c158ae9c56d25eeccf5bc56d024",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.5"
+    },
     "async": {
       "dependency": "direct main",
       "description": {
@@ -94,11 +114,11 @@
       "dependency": "direct main",
       "description": {
         "name": "badges",
-        "sha256": "cf1c88fb3777df69ccd630b80de5267f54efa4a39381b0404a7c03d56cb7c041",
+        "sha256": "4d53519c5883c74974b8efd2ea3cef85bab17b79406b83b91a022285c46e5560",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.0"
+      "version": "4.0.1"
     },
     "barbecue": {
       "dependency": "transitive",
@@ -204,11 +224,11 @@
       "dependency": "direct main",
       "description": {
         "name": "chewie",
-        "sha256": "5b8f00a9373252ddd2296d0d734b3b754380e6b4728ba848aff40e97fabad339",
+        "sha256": "56b6641693ddd72f0cd54ddfedf4f3e9390e6d7b7b22dc2503b7e6ad91476f7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.14.1"
+      "version": "1.17.2"
     },
     "cli_config": {
       "dependency": "transitive",
@@ -270,6 +290,26 @@
       "source": "hosted",
       "version": "3.0.0"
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
@@ -340,15 +380,25 @@
       "source": "hosted",
       "version": "1.0.9"
     },
+    "cupertino_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "cupertino_ui",
+        "sha256": "ea0b8170b40a86262b2fc21ac0625303f52df209dbf6fccc2b98b27eff44f6ce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.2"
+    },
     "dart_code_linter": {
       "dependency": "direct dev",
       "description": {
         "name": "dart_code_linter",
-        "sha256": "83d8739948c5d1538240b80c26d94d1de648c143d7c26bfe80f4e3215e4b5096",
+        "sha256": "56b42311d0e83a09521d2273eae34f87ebe12afc1390e2998de39b63d8d03b7b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.9"
+      "version": "4.4.2"
     },
     "dart_earcut": {
       "dependency": "transitive",
@@ -360,6 +410,16 @@
       "source": "hosted",
       "version": "1.2.0"
     },
+    "dart_jsonwebtoken": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_jsonwebtoken",
+        "sha256": "ad84e60181696513d04d5f2078e0bbc20365b911f46f647797317414bdc88fbe",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.4.1"
+    },
     "dart_polylabel2": {
       "dependency": "transitive",
       "description": {
@@ -394,21 +454,21 @@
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
     "desktop_drop": {
       "dependency": "direct main",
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
     "desktop_webview_window": {
       "dependency": "transitive",
@@ -424,11 +484,11 @@
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "0891702f96b2e465fe567b7ec448380e6b1c14f60af552a8536d9f583b6b8442",
+        "sha256": "ade1c36f8355d6284c98e4a47992ea263887ed3d1acb281e37635dd45f04c4aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.2.0"
+      "version": "13.3.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -444,21 +504,21 @@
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
     "emoji_picker_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "emoji_picker_flutter",
-        "sha256": "47794613fc533225bb506885e378e5b2c7097af06acbfd409a0bab444613a51e",
+        "sha256": "50f4da413a3dc5d2f59f2b0835ab3b3cce76c0779eb275058213506e6709503b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.3"
+      "version": "4.5.4"
     },
     "fake_async": {
       "dependency": "transitive",
@@ -504,11 +564,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "fdc6a37f715d19f35b131decf1ce39242eeed5ddae18c0818c3eccb731ab76be",
+        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.0.0-beta.7"
+      "version": "13.1.0"
+    },
+    "file_picker_darwin": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_darwin",
+        "sha256": "51aef9f4c80449c736e7cc02198675fda73689f0bd45a84da642cfeab0250d46",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.2"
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
+        "sha256": "bbdc085a6f168e63f147e9ce8988f79fa0800a58e7f25a48f762c60837107ba5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.0"
+    },
+    "file_picker_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_web",
+        "sha256": "b3004268da0c1b52baa18df430e7ec4438194de855a807d26b447cbf07ef3496",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.0"
     },
     "file_selector": {
       "dependency": "direct main",
@@ -606,6 +706,16 @@
       "source": "sdk",
       "version": "0.0.0"
     },
+    "flutter_callkit_incoming": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_callkit_incoming",
+        "sha256": "2d47db2e8d32d333e0352d37b0a4e643f606a54f8a541db17af7c42f18c58318",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.1.6"
+    },
     "flutter_driver": {
       "dependency": "transitive",
       "description": "flutter",
@@ -616,11 +726,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_foreground_task",
-        "sha256": "0dad7e6a4ac57aeb0e680e35ec7ae997f1a2b8579fdb85b16dd16e299b634f4f",
+        "sha256": "fe0e8c88fbdeb703161e20c54ffd10593fb112ccfa068c989ad2a93d28e4b976",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.0"
+      "version": "11.0.3"
     },
     "flutter_launcher_icons": {
       "dependency": "direct dev",
@@ -656,21 +766,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_local_notifications",
-        "sha256": "1447ba911c60f2ba3f25dae1af151ec187162566b0f57e37771bf0b400f013ad",
+        "sha256": "9ee28742343dd13df758bb4185e8ded37ac2d1aeca6648c3ba7862c99797517e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "22.3.0"
+      "version": "22.3.2"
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
@@ -712,11 +822,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_map",
-        "sha256": "ce1debbb29cade61964334b2a19c7c76e5bb2ef7dacf126c6424ee44036232f8",
+        "sha256": "9bbe5472f66ae648d2ca2efbce97fcaa04e71261fabd3e062f26728222d7f767",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.1"
+      "version": "8.3.2"
     },
     "flutter_new_badger": {
       "dependency": "direct main",
@@ -742,21 +852,21 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_rust_bridge",
-        "sha256": "e87d6b9ee934dcd24a128ccb2bd91905d2d5fe5c06245d6a8f5477d4907a437a",
+        "sha256": "ec69331e2335ab4d456c0a9fc700892c2c85b72b9c0cb39df3ecfe8833d5d5c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.12.0"
+      "version": "2.13.0"
     },
     "flutter_secure_storage": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "15e8c8fe269fdf7d469b23008ab3df521c8b826ed345820532364c31bdebace6",
+        "sha256": "d4e1fb6b2cb524868929e78dc0282fa000554b22060fb53789dc481c9fc95bb8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.0"
+      "version": "11.2.0"
     },
     "flutter_secure_storage_darwin": {
       "dependency": "transitive",
@@ -782,11 +892,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_platform_interface",
-        "sha256": "8ceea1223bee3c6ac1a22dabd8feefc550e4729b3675de4b5900f55afcb435d6",
+        "sha256": "4bc033841169d07f690d46d89dbc3f5305b6562820822445384c82e0866e2719",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.1.0"
     },
     "flutter_secure_storage_web": {
       "dependency": "transitive",
@@ -828,21 +938,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_vodozemac",
-        "sha256": "7e893533d757501eba4aedeecb54586ac2f3fa5e4f28de3e5723b383d5293d7e",
+        "sha256": "209e7661da113a5f889ae55d574c48f245145def64df9a9fcac04d147e6f9d4e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.1"
+      "version": "0.8.1"
     },
     "flutter_web_auth_2": {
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
@@ -864,11 +974,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_webrtc",
-        "sha256": "0f89dee7f4c35dab5611f351c3897a3bfe9f7057720cc7da209b52455af4316e",
+        "sha256": "ebf5ceef2897caae425ed65a38b2961c29d9d9a626159418ed460e1a65038c00",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.2"
+      "version": "1.6.2+hotfix.4"
     },
     "frontend_server_client": {
       "dependency": "transitive",
@@ -900,21 +1010,21 @@
       "dependency": "direct main",
       "description": {
         "name": "geolocator",
-        "sha256": "e146a6d63776582651e97a79cbe459f8e1211b100101fadcd84db83361fa599f",
+        "sha256": "4e41ad6bc072364ff01822531dac47936c065e5bf8f928f240a25bb51256ada0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.0.3"
+      "version": "14.1.1"
     },
     "geolocator_android": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_android",
-        "sha256": "86ea1654e4f61ff51466848e91c116b422d6010ea269fda0fbe1af7e9e742ce1",
+        "sha256": "1be90ea8aaaf9db8e7816b4fe0387f082ee8b5cf03355912dad90fb0a75717fa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.3"
+      "version": "5.1.1+1"
     },
     "geolocator_apple": {
       "dependency": "transitive",
@@ -940,11 +1050,11 @@
       "dependency": "transitive",
       "description": {
         "name": "geolocator_platform_interface",
-        "sha256": "cdb082e4f048b69da244117b7914cc60d2a8897546ffaa4f2529c786ded7aee2",
+        "sha256": "b640b6b687b14c66f51fe1130b1c2e8babbd408e0158052b92006b6675ca77fc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.8"
+      "version": "4.4.0"
     },
     "geolocator_web": {
       "dependency": "transitive",
@@ -980,11 +1090,21 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "5922b2861e2235a3504896f0d6fa07d84141b480cf52eecd2f42cd25585a9e8a",
+        "sha256": "530dcbb298dc7c319aea9e3b7c580a61effb2abee2c93825d2dd8d5af0e230f1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "18.0.2"
+    },
+    "golden_screenshot": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "golden_screenshot",
+        "sha256": "f1e894eb4d4f8c87a65b7d43ee95d84733f9e1e7980e3e0be5c3165b8b030792",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "17.3.0"
+      "version": "12.1.1"
     },
     "gsettings": {
       "dependency": "transitive",
@@ -1030,11 +1150,11 @@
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
     "html_unescape": {
       "dependency": "transitive",
@@ -1080,21 +1200,21 @@
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "f9881ff4998044947ec38d098bc7c8316ae1186fa786eddffdb867b9bc94dfce",
+        "sha256": "89ed75b2f8231fe676808c5564f9590d728024ded7ac782a7ed8474f1c95b72a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.12.0"
     },
     "image_picker": {
       "dependency": "direct main",
       "description": {
         "name": "image_picker",
-        "sha256": "d8402284df184bc05f4a2210c6c23983b0720f4cd87cbd05c5390a78af602667",
+        "sha256": "e71b1bd9e40124041128d60fc3034c7b1598e1bba4e570bba0c70301c817013a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.3"
+      "version": "1.2.4"
     },
     "image_picker_android": {
       "dependency": "transitive",
@@ -1176,11 +1296,11 @@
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
@@ -1242,6 +1362,16 @@
       "source": "hosted",
       "version": "0.10.6"
     },
+    "just_audio_media_kit": {
+      "dependency": "direct main",
+      "description": {
+        "name": "just_audio_media_kit",
+        "sha256": "f3cf04c3a50339709e87e90b4e841eef4364ab4be2bdbac0c54cc48679f84d23",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
     "just_audio_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -1312,6 +1442,16 @@
       "source": "hosted",
       "version": "1.6.2"
     },
+    "light_compressor_v2": {
+      "dependency": "direct main",
+      "description": {
+        "name": "light_compressor_v2",
+        "sha256": "3f628c420ff5bdb2fa87956bb4cf38c6d0323fad6584cb96ead4fbc651048035",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.9.1"
+    },
     "linkify": {
       "dependency": "transitive",
       "description": {
@@ -1332,6 +1472,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "livekit_client": {
+      "dependency": "direct main",
+      "description": {
+        "name": "livekit_client",
+        "sha256": "1d2ae53abac63fdf8ac2c3f37529094b920048e5e459f29c1140b885d0cdf325",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.13.1"
+    },
     "local_auth": {
       "dependency": "direct main",
       "description": {
@@ -1402,6 +1552,26 @@
       "source": "hosted",
       "version": "1.3.0"
     },
+    "lottie": {
+      "dependency": "direct main",
+      "description": {
+        "name": "lottie",
+        "sha256": "0bd56a8c5c2944386313588408bf93a379e6fca69f736d585c538e35e72ccd5c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.6.1"
+    },
+    "managed_configurations": {
+      "dependency": "direct main",
+      "description": {
+        "name": "managed_configurations",
+        "sha256": "ee67e1c75cfead3c8871e935c87d3e44d91b552a0a02e33e280aa957b01fe6b8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
+    },
     "markdown": {
       "dependency": "transitive",
       "description": {
@@ -1416,11 +1586,11 @@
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
@@ -1432,25 +1602,65 @@
       "source": "hosted",
       "version": "0.13.0"
     },
+    "material_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "material_ui",
+        "sha256": "98ab9eda579ecae623e4b376c603035c5def78ce706f735f30bd632af5814695",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.0"
+    },
     "matrix": {
       "dependency": "direct main",
       "description": {
         "name": "matrix",
-        "sha256": "3d6c6b6dabbcca8e16a4ebfb19baddcd54a15654909d4b6a39fbc657f6727d01",
+        "sha256": "5c7afb10467790769c87285545eb2de79c40696dcc1f4fe515b63c69674671da",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "14.1.0"
+    },
+    "media_kit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit",
+        "sha256": "ae9e79597500c7ad6083a3c7b7b7544ddabfceacce7ae5c9709b0ec16a5d6643",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.6"
+    },
+    "media_kit_libs_linux": {
+      "dependency": "direct main",
+      "description": {
+        "name": "media_kit_libs_linux",
+        "sha256": "2b473399a49ec94452c4d4ae51cfc0f6585074398d74216092bf3d54aac37ecf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.1"
+    },
+    "media_kit_libs_windows_audio": {
+      "dependency": "direct main",
+      "description": {
+        "name": "media_kit_libs_windows_audio",
+        "sha256": "c2fd558cc87b9d89a801141fcdffe02e338a3b21a41a18fbd63d5b221a1b8e53",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.1"
+      "version": "1.0.9"
     },
     "meta": {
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
     "mgrs_dart": {
       "dependency": "transitive",
@@ -1466,21 +1676,31 @@
       "dependency": "direct main",
       "description": {
         "name": "mime",
-        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
+        "sha256": "bd47de35f07e27267e69c8c8b22edf9473bfee170a60d60fcc93730c5144b7f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
+    },
+    "mime_type": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mime_type",
+        "sha256": "d652b613e84dac1af28030a9fba82c0999be05b98163f9e18a0849c6e63838bb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
     },
     "native_imaging": {
       "dependency": "direct main",
       "description": {
         "name": "native_imaging",
-        "sha256": "33efb2fb86f7e04f917969a5f61618b89765dd324a3683251d32349ff6338a2b",
+        "sha256": "d2be04d39c6533f648831d832199b6d0289df4865655e2fa97bbdef3a38dd66d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "1.0.0"
     },
     "native_toolchain_c": {
       "dependency": "transitive",
@@ -1512,6 +1732,16 @@
       "source": "hosted",
       "version": "1.0.0"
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
     "node_preamble": {
       "dependency": "transitive",
       "description": {
@@ -1532,15 +1762,15 @@
       "source": "hosted",
       "version": "9.3.0"
     },
-    "opus_caf_converter_dart": {
+    "ogg_caf_converter": {
       "dependency": "direct main",
       "description": {
-        "name": "opus_caf_converter_dart",
-        "sha256": "e08156066916f790a54df305e103d6dec4d853ec23147e6a02eda3c06f67ba1a",
+        "name": "ogg_caf_converter",
+        "sha256": "3faa20f7ae854d6eda233773756de3eddb6c8d4fdc6d0165da992ded95240818",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.1"
+      "version": "0.1.4"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1556,11 +1786,11 @@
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
@@ -1586,11 +1816,11 @@
       "dependency": "direct main",
       "description": {
         "name": "particles_network",
-        "sha256": "afa9c9c70d7f13dcb2a4059edde4b6baa3b9a69ab899712522cbbd68bbd59095",
+        "sha256": "93ccc38327763d13b3a8b93ff9ab8f2fa2518c22efe45ba99ed09eae61f9c3bd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.9.5"
+      "version": "1.9.6"
     },
     "pasteboard": {
       "dependency": "direct main",
@@ -1702,6 +1932,16 @@
       "source": "hosted",
       "version": "2.1.8"
     },
+    "pointycastle": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pointycastle",
+        "sha256": "92aa3841d083cc4b0f4709b5c74fd6409a3e6ba833ffc7dc6a8fee096366acf5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.0"
+    },
     "pool": {
       "dependency": "transitive",
       "description": {
@@ -1752,6 +1992,16 @@
       "source": "hosted",
       "version": "3.0.0"
     },
+    "protobuf": {
+      "dependency": "transitive",
+      "description": {
+        "name": "protobuf",
+        "sha256": "75ec242d22e950bdcc79ee38dd520ce4ee0bc491d7fadc4ea47694604d22bf06",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.0.0"
+    },
     "provider": {
       "dependency": "direct main",
       "description": {
@@ -1816,11 +2066,11 @@
       "dependency": "direct main",
       "description": {
         "name": "qr_code_scanner_plus",
-        "sha256": "20a1abc3d12e48ad1c58eb6f31cabed23cc29469c325e750d6e838613170c94b",
+        "sha256": "166b128820cb6592eacd579a1d6c538aa6d9e8804636b787b694c4e96e6f9812",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.3.0"
     },
     "qr_image": {
       "dependency": "direct main",
@@ -1846,21 +2096,21 @@
       "dependency": "direct main",
       "description": {
         "name": "receive_sharing_intent",
-        "sha256": "ec76056e4d258ad708e76d85591d933678625318e411564dcb9059048ca3a593",
+        "sha256": "72f229a38f2910029c11d840770c173b27072e348ef3376130b37514bc4556f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.1"
+      "version": "1.9.0"
     },
     "record": {
       "dependency": "direct main",
       "description": {
         "name": "record",
-        "sha256": "82539d1372e23cf51375fdfcba084f39912bcbf9a953b75d56596691f8f11c0f",
+        "sha256": "7c4467dec63435c9206db183f8a4672cf8a62f5e5579e45803ceada8330756e7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.1"
+      "version": "7.1.2"
     },
     "record_android": {
       "dependency": "transitive",
@@ -1962,6 +2212,16 @@
       "source": "hosted",
       "version": "0.28.0"
     },
+    "safe_local_storage": {
+      "dependency": "transitive",
+      "description": {
+        "name": "safe_local_storage",
+        "sha256": "494b982d5edb71030650ea463d939670e91b232b588323dc75229d2c5f23e7b7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.6"
+    },
     "safe_url_check": {
       "dependency": "transitive",
       "description": {
@@ -2046,11 +2306,11 @@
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
@@ -2066,11 +2326,11 @@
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
@@ -2232,21 +2492,21 @@
       "dependency": "transitive",
       "description": {
         "name": "sqflite_common",
-        "sha256": "5bf6a55c166e73bf651ba7ec3ed486e577620e3dc8f3a9c6a258a8031b624590",
+        "sha256": "077e38e82c099534146a2fb31b608c2a3a4489a0f21d9af6b2f5c87b566a1ea0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.11"
+      "version": "2.5.13"
     },
     "sqflite_common_ffi": {
       "dependency": "direct main",
       "description": {
         "name": "sqflite_common_ffi",
-        "sha256": "5ccd38136edb9beb3213f6927775d52db70dfdadcdb28dad1f625ca9f2b9824f",
+        "sha256": "4cb6179390549743fc1a5a2fb8f134e5ad87ce459f6f4e563531487dadd81710",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.4"
     },
     "sqlite3": {
       "dependency": "transitive",
@@ -2342,31 +2602,31 @@
       "dependency": "transitive",
       "description": {
         "name": "test",
-        "sha256": "8d9ceddbab833f180fbefed08afa76d7c03513dfdba87ffcec2718b02bbcbf20",
+        "sha256": "ca578dc12bb8b2f40b67b7d3bd2fac4f31c01a6ff7130a14e2597b919934507f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.31.0"
+      "version": "1.31.1"
     },
     "test_api": {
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
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "1991d4cfe85d5043241acac92962c3977c8d2f2add1ee73130c7b286417d1d34",
+        "sha256": "d2e98ec12998368dc59ddd47ab709f2cd55acd6b66dc7db764455a44082f4bc5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.17"
+      "version": "0.6.18"
     },
     "timezone": {
       "dependency": "transitive",
@@ -2498,15 +2758,25 @@
       "source": "hosted",
       "version": "0.3.2"
     },
+    "uri_parser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "uri_parser",
+        "sha256": "051c62e5f693de98ca9f130ee707f8916e2266945565926be3ff20659f7853ce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
     "url_launcher": {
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
@@ -2579,7 +2849,7 @@
       "version": "3.1.5"
     },
     "uuid": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "uuid",
         "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
@@ -2592,31 +2862,21 @@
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
-    "video_compress": {
-      "dependency": "direct main",
-      "description": {
-        "name": "video_compress",
-        "sha256": "31bc5cdb9a02ba666456e5e1907393c28e6e0e972980d7d8d619a7beda0d4f20",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.1.4"
+      "version": "2.4.2"
     },
     "video_player": {
       "dependency": "direct main",
       "description": {
         "name": "video_player",
-        "sha256": "20ef311160e2ced020a62f38e4cc399a1bf289e722fc5fe37c9d7b18e44c9e8d",
+        "sha256": "07ae1e03f2d4c8e2e9a75ee678f90acbc4506d4458a9c628512d119a1eee5754",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.0"
+      "version": "2.14.1"
     },
     "video_player_android": {
       "dependency": "transitive",
@@ -2669,34 +2929,34 @@
       "version": "15.2.0"
     },
     "vodozemac": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "vodozemac",
-        "sha256": "7726f6c53bec7458b83820500b408a7d2d1804aae018c81bafae918d1a179313",
+        "sha256": "efce261575f7de97ebd052b16775cd57f940e8212af47d288050c166b9f9a167",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.0"
+      "version": "0.8.0"
     },
     "wakelock_plus": {
       "dependency": "direct main",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "7253bca0fcf40d8413ddfcf4d2a1fa0a82475e79be25a4f2c564b695c9351486",
+        "sha256": "22b3e7e937721de70e63c85e7139f4ac781dc22863b9262431a53ac030eb074b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.7.0"
+      "version": "1.8.0"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus_platform_interface",
-        "sha256": "0618d1799f0b28bcf98255b4ee8313e6fc4d38589dc4ee5fe5840d57d1aff6da",
+        "sha256": "764c25504562abc8ac3406f5d175f126b276e6ba916c7c2675690b73368ca384",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
     },
     "watcher": {
       "dependency": "transitive",
@@ -2779,7 +3039,7 @@
       "version": "1.0.1"
     },
     "webrtc_interface": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "webrtc_interface",
         "sha256": "c6f100eac5057d9a817a60473126f9828c796d42884d498af4f339c97b21014f",
@@ -2828,6 +3088,16 @@
       "source": "hosted",
       "version": "0.0.4"
     },
+    "windows_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "windows_file_picker",
+        "sha256": "9f3aa833068b09e380fdc59560ad260a4a14e9397173abb533699f967443602e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
     "wkt_parser": {
       "dependency": "transitive",
       "description": {
@@ -2880,7 +3150,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": ">=3.44.0"
+    "dart": ">=3.13.0 <4.0.0",
+    "flutter": ">=3.47.0"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
index 11cb0876eee1..8e96bd007385 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/libwebrtc-info.json
@@ -5,5 +5,12 @@
       "linux-x64": "sha256-uzS07voCGM1zs663UalYpb8pWiYpkrKMxKt/wB4rcB4=",
       "linux-arm64": "sha256-nMMU/HrCN4zSB4vO1O4TfJRBtK87OX+zYbxZRq8Q4Us="
     }
+  },
+  "1.6.2+hotfix.4": {
+    "version": "libwebrtc.m150.7871.03",
+    "hashes": {
+      "linux-x64": "sha256-i7YWInDjoIjtuo7Y19m20zXJpIQCa4Ez4uFT/PtXDCY=",
+      "linux-arm64": "sha256-BHy0RtxoTnnEtoLLFz16+kt1uddwochNlvz2n4FgumU="
+    }
   }
 }
