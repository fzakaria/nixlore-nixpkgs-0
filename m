From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: 0.9.9 -> 0.9.97
Date: Mon, 30 Nov 2026 09:31:54 +0000
Message-ID: <595481.patch.9d45535df319@nixpkgs.nixlore.dev>
In-Reply-To: <595481@nixpkgs.nixlore.dev>
References: <595481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595481/commits/9d45535df319920a9e434b5c3e4edd38b8ebea9d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/git-hashes.json   |   7 +-
 pkgs/by-name/ma/mangayomi/package.nix       |  10 +-
 pkgs/by-name/ma/mangayomi/pubspec.lock.json | 550 ++++++++++----------
 3 files changed, 269 insertions(+), 298 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/git-hashes.json b/pkgs/by-name/ma/mangayomi/git-hashes.json
index 7de0dbd05a14..013df70bff25 100644
--- a/pkgs/by-name/ma/mangayomi/git-hashes.json
+++ b/pkgs/by-name/ma/mangayomi/git-hashes.json
@@ -1,12 +1,9 @@
 {
-  "desktop_webview_window": "sha256-lEzlXCgwwBpb6guQq9gdV/c5IAU28WER/NfVStSopXk=",
   "device_info_plus": "sha256-90wC3u8ZzJ/vcsZ/aePCeZDUpHyZWes012qipP/Qc58=",
-  "flutter_discord_rpc_fork": "sha256-xKCcyOenBMcdyYViZ7YKIaS2CcoAHgjRlrIBiNYIli0=",
+  "flutter_discord_rpc_fork": "sha256-jtHrv5ScxuL8NkzXVBtoL9tyAK7pC54pcqBbvO0+LiM=",
   "flutter_inappwebview": "sha256-i71QqgP1xfwr7fFonIjMjcDQWiGcK6V/JpRGJdd7PBE=",
   "flutter_qjs": "sha256-3hiraXcZyjCH1HA2YUKItfyB17Eoe2mNpGlgKghIG4U=",
-  "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
-  "isar_community_generator": "sha256-4M5nmNvWGJK5CdK4oMrhFjOTdcGg5wo15zDruVEa97k=",
-  "m_extension_server": "sha256-n4p1fxvgGL9X6Sw0fJauKaOaiUc6HHCxWNfOvTvaiVg=",
+  "m_extension_server": "sha256-m25vPizGGh1S/t9/3wI9I2EjPdcUe30W4sLZKilr+B0=",
   "media_kit": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
   "media_kit_libs_android_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
   "media_kit_libs_ios_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 34bd27b37f03..84c5e413274a 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  flutter347,
+  flutter350,
   rustPlatform,
   fetchFromGitHub,
   copyDesktopItems,
@@ -16,13 +16,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.9.9";
+  version = "0.9.97";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-J3YPn6Q8GM6Tc+OrYbJIR8u1H8vGLwrYiK0g0LZinnw=";
+    hash = "sha256-rfQJ9Qlha8U/VN8YI1KwoJWsQUxQkOOjMzaC9O3BPVE=";
   };
 
   metaCommon = {
@@ -39,7 +39,7 @@ let
 
     sourceRoot = "${src.name}/rust";
 
-    cargoHash = "sha256-q/jlamNxHrBe4z+MIpNr4T4HJgPsJMh0x18bXr4HKtU=";
+    cargoHash = "sha256-iIdY+4TueG6KZD9wVBrfhOolCo5phQbiZXcLswcGlwU=";
 
     passthru.libraryPath = "lib/librust_lib_mangayomi.so";
 
@@ -50,7 +50,7 @@ let
     meta = metaCommon;
   };
 in
-flutter347.buildFlutterApplication {
+flutter350.buildFlutterApplication {
   inherit pname version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ma/mangayomi/pubspec.lock.json b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
index 09a46604a45d..a07900653ff6 100644
--- a/pkgs/by-name/ma/mangayomi/pubspec.lock.json
+++ b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
@@ -4,31 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "c209688d9f5a5f26b2fb47a188131a6fb9e876ae9e47af3737c0b4f58a93470d",
+        "sha256": "9bfb8122e2505aca17219018593c384a87166cfe860d11c7ae927e7f978eb05f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "91.0.0"
+      "version": "110.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "f51c8499b35f9b26820cfe914828a6a98a94efd5cc78b37bb7d03debae3a1d08",
+        "sha256": "74c36179c4de542efea24c9dff78324375e4b118a2c1e14e8a7659f457947f8d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.4.1"
+      "version": "14.6.0"
     },
     "analyzer_buffer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer_buffer",
-        "sha256": "aba2f75e63b3135fd1efaa8b6abefe1aa6e41b6bd9806221620fa48f98156033",
+        "sha256": "f890a2e708e38fbf4238ad2f9fd3d506538acdddb0cd8eb2c3e8c7bd17784b57",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.11"
+      "version": "0.3.4"
     },
     "android_file_picker": {
       "dependency": "transitive",
@@ -54,21 +54,21 @@
       "dependency": "direct main",
       "description": {
         "name": "app_links",
-        "sha256": "f8db46d2ea9ff6f3a37191a7fd5b7813da1253ace8c32c1b9eadace41d1188ea",
+        "sha256": "08ba88bf19d9edea33130cb71c8ced2cb982b4e00b82efef4a434d1357bc69c3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.2.1"
+      "version": "7.2.2"
     },
     "app_links_linux": {
       "dependency": "transitive",
       "description": {
         "name": "app_links_linux",
-        "sha256": "f5f7173a78609f3dfd4c2ff2c95bd559ab43c80a87dc6a095921d96c05688c81",
+        "sha256": "9ccb5802085a1e57bb07b6256fd1d61a78c7ec104944d4965e62938b4fefd9cb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "1.0.4"
     },
     "app_links_platform_interface": {
       "dependency": "transitive",
@@ -84,21 +84,21 @@
       "dependency": "transitive",
       "description": {
         "name": "app_links_web",
-        "sha256": "af060ed76183f9e2b87510a9480e56a5352b6c249778d07bd2c95fc35632a555",
+        "sha256": "382d32c6f486f15b1d7f5d6a37a70a481a4fc08382eef419d373169921a3e765",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4"
+      "version": "1.0.5"
     },
     "archive": {
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "6c5bcd986e06b94e3c40244af471750840a3d2341d1f9763a1100a14add517b4",
+        "sha256": "0d58d1fa1fddf6588251ccf2819f3fb3b6d0452c1b2813ac7413a05592bfbefe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.5.2"
     },
     "args": {
       "dependency": "transitive",
@@ -154,11 +154,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "45d14a0fb23e018d8287c32fc98d726ce466b231928ed9b9200f29bd3ccd39ae",
+        "sha256": "8a5c5761af8e31748bba3c82f68925ace40f3225c3eea25be9beb57eca7cd7a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "4.0.11"
     },
     "build_cli_annotations": {
       "dependency": "transitive",
@@ -184,21 +184,21 @@
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "e1d40ef3f7934986d5da2271b1ba07794921ce263e44d622fb6c406d76589e33",
+        "sha256": "39ab65f7c60c19af64b9ef96e6a5d3ab48355f7dddfd98a9079d55a8cb6628fc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.6"
+      "version": "4.1.7"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
+        "sha256": "6feadd32d90a68253c1f7b4fcff76adb4b41ad32a53f8bad835dc65f01ac9dc5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.15.1"
+      "version": "2.16.2"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -240,16 +240,6 @@
       "source": "hosted",
       "version": "2.0.4"
     },
-    "cli_config": {
-      "dependency": "transitive",
-      "description": {
-        "name": "cli_config",
-        "sha256": "ac20a183a07002b700f0c25e61b7ee46b23c309d76ab7b7640a028f18e4d99ec",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
     "cli_util": {
       "dependency": "transitive",
       "description": {
@@ -284,11 +274,11 @@
       "dependency": "transitive",
       "description": {
         "name": "code_builder",
-        "sha256": "aa5932e94c6c39c2f9ec4e5e06dfdd11a9430a61f6c41b6ba75b28ce0c481baf",
+        "sha256": "811709c1badd02fc054039a13f66e0db1961865f9a314175f68c3eaeebec786f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.12.0"
+      "version": "4.13.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -330,16 +320,6 @@
       "source": "hosted",
       "version": "3.1.2"
     },
-    "coverage": {
-      "dependency": "transitive",
-      "description": {
-        "name": "coverage",
-        "sha256": "956a3de0725ca232ad353565a8290d3357592bf4250f6f298a185e2d949c5d3d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.15.1"
-    },
     "cross_file": {
       "dependency": "transitive",
       "description": {
@@ -384,31 +364,31 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "c23816577a1280cff409e989541767887011f8f1d8c1863a794ed308af46f2a9",
+        "sha256": "369e39a1c5c030a6212589c3da1809920b1c2cfade7b02aade7695bfa4b88c3a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "1.1.6"
     },
     "d4rt": {
       "dependency": "direct main",
       "description": {
         "name": "d4rt",
-        "sha256": "42f63dcb886279272b617700c166f16e7730baa19572029edc8b4501d3a39360",
+        "sha256": "2c1945b95dbe22a6aa007942c3eae8d1b3bc62939f035d4d8a2d4c15d275c252",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.4"
+      "version": "0.2.6"
     },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "a9c30492da18ff84efe2422ba2d319a89942d93e58eb0b73d32abe822ef54b7b",
+        "sha256": "a0e4f65339b31eb6a9e6a12e14b4682a48d46fbc54a82f4a702396fbdbac63a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.3"
+      "version": "3.1.14"
     },
     "dartx": {
       "dependency": "transitive",
@@ -433,13 +413,12 @@
     "desktop_webview_window": {
       "dependency": "direct main",
       "description": {
-        "path": "packages/desktop_webview_window",
-        "ref": "main",
-        "resolved-ref": "81653aaaa923da75d943513c67f693ccbabeba09",
-        "url": "https://github.com/kodjodevf/desktop_webview_window.git"
+        "name": "desktop_webview_window",
+        "sha256": "faeb95926f046a93a2b8325445a7f889d4b7772ff01b4b63b47c7c891bf9ac5b",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "0.3.0"
+      "source": "hosted",
+      "version": "0.4.0"
     },
     "device_info_plus": {
       "dependency": "direct main",
@@ -462,16 +441,6 @@
       "source": "hosted",
       "version": "8.1.0"
     },
-    "draggable_menu": {
-      "dependency": "direct main",
-      "description": {
-        "name": "draggable_menu",
-        "sha256": "1a748cea94fa64263e7708a98f5bc9d0fa560bfaffd521df4d607ea4393bfbd8",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.4.1"
-    },
     "encrypt": {
       "dependency": "direct main",
       "description": {
@@ -516,11 +485,11 @@
       "dependency": "direct main",
       "description": {
         "name": "external_path",
-        "sha256": "68a18a2aa51ec012d7013ea2a80305dc5372f3577a2bbcc7dcc5550b25a5a73b",
+        "sha256": "e39faf2cde303462027e9fe5dbf601d0233e8e2f25fa3acfbf218ccef215b877",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "3.0.0"
     },
     "fading_edge_scrollview": {
       "dependency": "transitive",
@@ -646,21 +615,21 @@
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
@@ -693,12 +662,22 @@
       "description": {
         "path": ".",
         "ref": "update_frb",
-        "resolved-ref": "6b9771302cfa2893bb02fc5da8f3a3fd6b8444dc",
+        "resolved-ref": "b74a8ccff41ac55b21dd5956c8c46512f7c1f278",
         "url": "https://github.com/kodjodevf/flutter-discord-rpc.git"
       },
       "source": "git",
       "version": "1.0.5"
     },
+    "flutter_foreground_task": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_foreground_task",
+        "sha256": "fc5c01a5e1b8f7bb51d0c737714f0c50440dbdf1aeddc5f8cbba313aa6fd4856",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.2.2"
+    },
     "flutter_html": {
       "dependency": "direct main",
       "description": {
@@ -841,11 +820,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_riverpod",
-        "sha256": "38ec6c303e2c83ee84512f5fc2a82ae311531021938e63d7137eccc107bf3c02",
+        "sha256": "2b7f9d2a3c730ac1a98221b420cef966b990fca7ab546ede324642ca57a533e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "3.4.3"
     },
     "flutter_rust_bridge": {
       "dependency": "direct main",
@@ -936,23 +915,22 @@
     "flutter_web_auth_2": {
       "dependency": "direct main",
       "description": {
-        "path": "flutter_web_auth_2",
-        "ref": "3.x-without-v1",
-        "resolved-ref": "48682f19576001e50104a602d891343850adb67f",
-        "url": "https://github.com/ThexXTURBOXx/flutter_web_auth_2.git"
+        "name": "flutter_web_auth_2",
+        "sha256": "dd8b5fbfb85e1c8c1f5c650e2edc4327b55dfda62d4204dd45acd2159f1e99e7",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "3.1.2-without-v1"
+      "source": "hosted",
+      "version": "6.0.0-alpha.9"
     },
     "flutter_web_auth_2_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_web_auth_2_platform_interface",
-        "sha256": "e8669e262005a8354389ba2971f0fc1c36188481234ff50d013aaf993f30f739",
+        "sha256": "d1fabf4a00229e11570866045e5d0c203d7fd1f7680840cb190f315dd12da2fd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "6.0.0-alpha.9"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -974,11 +952,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "freezed",
-        "sha256": "13065f10e135263a4f5a4391b79a8efc5fb8106f8dd555a9e49b750b45393d77",
+        "sha256": "cb910646cb09265d49077b63b600ef1f5a718c1d6031836432237ddeabae1b12",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.3"
+      "version": "4.0.3"
     },
     "freezed_annotation": {
       "dependency": "direct main",
@@ -990,16 +968,6 @@
       "source": "hosted",
       "version": "3.1.0"
     },
-    "frontend_server_client": {
-      "dependency": "transitive",
-      "description": {
-        "name": "frontend_server_client",
-        "sha256": "f64a0333a82f30b0cca061bc3d143813a486dc086b574bfb233b7c1372427694",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.0.0"
-    },
     "glob": {
       "dependency": "transitive",
       "description": {
@@ -1014,21 +982,21 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "530dcbb298dc7c319aea9e3b7c580a61effb2abee2c93825d2dd8d5af0e230f1",
+        "sha256": "07089be6dc124eb9596a51b5e359c657f30a59929287f11b126c2cd13eaaece0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "18.0.2"
+      "version": "18.1.1"
     },
     "google_fonts": {
       "dependency": "direct main",
       "description": {
         "name": "google_fonts",
-        "sha256": "e3cb3ee6b47fd2472c23de6da5744796a4da195137759ddb3fbcc9467b7b3c7d",
+        "sha256": "fdbbfbbb1a62f376ab29fa9627561d389751fb984da0b630ce3326e272911c8a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.1"
+      "version": "9.0.0"
     },
     "graphs": {
       "dependency": "transitive",
@@ -1050,16 +1018,6 @@
       "source": "hosted",
       "version": "6.0.0"
     },
-    "gtk": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gtk",
-        "sha256": "4ff85b2a16724029dd9e5bbb5a94b6918f9973f74ba571c949d2002801879cf5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.0"
-    },
     "hooks": {
       "dependency": "direct main",
       "description": {
@@ -1114,11 +1072,11 @@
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
@@ -1134,11 +1092,11 @@
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "a1e7f4951e538a568e14b856702afc9ae1d2f4b202daced8d22c1b9cd211ce89",
+        "sha256": "89ed75b2f8231fe676808c5564f9590d728024ded7ac782a7ed8474f1c95b72a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.1"
+      "version": "4.12.0"
     },
     "infinite_listview": {
       "dependency": "transitive",
@@ -1154,11 +1112,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "inno_bundle",
-        "sha256": "544ca69ce64c5b06b346f328170ae407ca99605beab23ccc779b39acf6ba1c9a",
+        "sha256": "236e6c245275854a5b2c6b8b7e1cb199edc9f00040ae1c6e29b237891c9bc977",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.0"
+      "version": "0.12.0"
     },
     "intl": {
       "dependency": "direct main",
@@ -1184,32 +1142,31 @@
       "dependency": "direct main",
       "description": {
         "name": "isar_community",
-        "sha256": "683fd093956eac3a660776afb70d65d50a3391b3587b40b89e3d12586b8cc47f",
+        "sha256": "5046967047825b8699b66ad41f29c68c4eaefd54e236f6dea9e90e0b8063442a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.3.2"
+      "version": "3.4.1"
     },
     "isar_community_flutter_libs": {
       "dependency": "direct main",
       "description": {
         "name": "isar_community_flutter_libs",
-        "sha256": "c44340fa38c81ef16d924202d443bbe799cde4826be9a31a9dc92ee612e1966f",
+        "sha256": "541b07c0de7b5bd28e76cafc9fb56fac521186937bf309231572bf16551ef2f1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.3.2"
+      "version": "3.4.1"
     },
     "isar_community_generator": {
       "dependency": "direct dev",
       "description": {
-        "path": ".",
-        "ref": "v3",
-        "resolved-ref": "3e0a12223e13075faa16dd9afff9a5e252fcd79a",
-        "url": "https://github.com/kodjodevf/isar-community-generator.git"
+        "name": "isar_community_generator",
+        "sha256": "7db0aa41a2b03dc2d7c38b23ff2dfb1e06c7e43c2ac8831524595446d3f31808",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "3.3.0"
+      "source": "hosted",
+      "version": "3.4.1"
     },
     "isolate_contactor": {
       "dependency": "transitive",
@@ -1245,11 +1202,11 @@
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "b2310cdd4c18c65c081ab141a41efa94aa26c65431803703ece51996f174f351",
+        "sha256": "0dd33d67797560f66e961a6053882d4df54bd345bf063b8fe7ea133f7ad8b191",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "1.0.4+1"
     },
     "jni_util": {
       "dependency": "transitive",
@@ -1351,6 +1308,16 @@
       "source": "hosted",
       "version": "1.0.2"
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
     "local_auth": {
       "dependency": "direct main",
       "description": {
@@ -1365,21 +1332,21 @@
       "dependency": "transitive",
       "description": {
         "name": "local_auth_android",
-        "sha256": "76c389998fe95cff4352644776ab5775f24ddd58f179dbf3df1b9c268cbbadc4",
+        "sha256": "e2ceb84cdecefe1bc0ddd4ac308b0f6525bbfa0a60d0e552082b2970e1fb38c2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.3.0"
     },
     "local_auth_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "local_auth_darwin",
-        "sha256": "b1b2d938cc3511512e552d92e782e055b8dc29c83e21c59e6ecfc6bd79ab0744",
+        "sha256": "45a9db01b57082bc9d6115cb25eb8fc0b72f43e5f330819bdd8352ecdae87589",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.4"
+      "version": "2.0.5"
     },
     "local_auth_platform_interface": {
       "dependency": "transitive",
@@ -1416,11 +1383,20 @@
       "description": {
         "path": ".",
         "ref": "HEAD",
-        "resolved-ref": "664fd81aeed63d7d234d95baa907bd285ffa59bc",
+        "resolved-ref": "95343eebc4619af0567ec612fc51f12c81074c5a",
         "url": "https://github.com/kodjodevf/m_extension_server.git"
       },
       "source": "git",
-      "version": "0.1.1"
+      "version": "0.1.2"
+    },
+    "mangayomi_sync": {
+      "dependency": "direct main",
+      "description": {
+        "path": "packages/mangayomi_sync",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.1.0"
     },
     "marquee": {
       "dependency": "direct main",
@@ -1452,15 +1428,25 @@
       "source": "hosted",
       "version": "0.13.0"
     },
-    "material_ui": {
+    "material_symbols_icons": {
       "dependency": "transitive",
+      "description": {
+        "name": "material_symbols_icons",
+        "sha256": "bd513edc2bc9b034108d5518c48cf5cebbb67d0653728cc452368cb27ca80bb0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.2960.0"
+    },
+    "material_ui": {
+      "dependency": "direct main",
       "description": {
         "name": "material_ui",
-        "sha256": "32d98f11cf5942a095a8c3e01b03e4de3b17941437713dcf36b1088fb62e23d2",
+        "sha256": "474c135fd46b56ff1d35ca982155e8863d28fbc6464d1192acf4ee53a738680e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.11.0"
     },
     "media_kit": {
       "dependency": "direct main",
@@ -1570,15 +1556,25 @@
       "source": "hosted",
       "version": "2.1.0"
     },
+    "mobile_scanner": {
+      "dependency": "direct main",
+      "description": {
+        "name": "mobile_scanner",
+        "sha256": "175c62fc813c2bd762757359a2088f8cbdb72020cf85d4cd27fc4d3fe59be058",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.5.0"
+    },
     "mockito": {
       "dependency": "transitive",
       "description": {
         "name": "mockito",
-        "sha256": "eff30d002f0c8bf073b6f929df4483b543133fcafce056870163587b03f1d422",
+        "sha256": "6c1970612452260366064d4df80fdb3eece1ec5e52610ae34a0e51f2f3d8e64f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.6.4"
+      "version": "5.8.1"
     },
     "native_toolchain_c": {
       "dependency": "direct main",
@@ -1600,16 +1596,6 @@
       "source": "hosted",
       "version": "0.5.0"
     },
-    "node_preamble": {
-      "dependency": "transitive",
-      "description": {
-        "name": "node_preamble",
-        "sha256": "6e7eac89047ab8a8d26cf16127b5ed26de65209847630400f9aefd7cd5c730db",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.2"
-    },
     "numberpicker": {
       "dependency": "direct main",
       "description": {
@@ -1634,11 +1620,11 @@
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
@@ -1755,11 +1741,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "066bbbc60031b63b916a3871e7bb4b6a8c5e7cec8146dafec53d1da304eff0a5",
+        "sha256": "b69e6b8300f9584af5ab81b41cdaa544e1b45e6fca0a30b0f9a9a120d90fc8a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.2"
+      "version": "9.6.4"
     },
     "permission_handler_html": {
       "dependency": "transitive",
@@ -1861,6 +1847,16 @@
       "source": "hosted",
       "version": "6.5.2"
     },
+    "pretty_qr_code": {
+      "dependency": "direct main",
+      "description": {
+        "name": "pretty_qr_code",
+        "sha256": "474f8a4512113fba06f14a6ec9bbf42353b4e651d7a520e3096f2a9b6bbe7a8a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.6.0"
+    },
     "process": {
       "dependency": "transitive",
       "description": {
@@ -1915,11 +1911,21 @@
       "dependency": "transitive",
       "description": {
         "name": "pubspec_parse",
-        "sha256": "c38b81cbf34450b67e0265d73433569d12e34782e30ed769c9cc99c9d5f2e796",
+        "sha256": "9ac81c01ffd6a9cf9b2713288834fbaaf6aebde05ffdf02d380e68b8e06f27d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
+    },
+    "qr": {
+      "dependency": "transitive",
+      "description": {
+        "name": "qr",
+        "sha256": "2c0189dca64a3ab08dda7acd7911c89af2374f08eb4eaded3e8ef4609f3b9c8b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.3"
     },
     "quiver": {
       "dependency": "transitive",
@@ -1961,45 +1967,54 @@
       "source": "hosted",
       "version": "1.1.1"
     },
+    "remote_webview_interceptor": {
+      "dependency": "direct main",
+      "description": {
+        "path": "packages/remote_webview_interceptor",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.0.0"
+    },
     "riverpod": {
       "dependency": "transitive",
       "description": {
         "name": "riverpod",
-        "sha256": "16ff608d21e8ea64364f2b7c049c94a02ab81668f78845862b6e88b71dd4935a",
+        "sha256": "484dfc873ea4c4f4240e5635444fa066f87b07862b7279ebd004a2b71fba4b7a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "3.4.3"
     },
     "riverpod_analyzer_utils": {
       "dependency": "transitive",
       "description": {
         "name": "riverpod_analyzer_utils",
-        "sha256": "947b05d04c52a546a2ac6b19ef2a54b08520ff6bdf9f23d67957a4c8df1c3bc0",
+        "sha256": "bb13cb3985815840cc103eda1027158358c5fdc00f308fc6f76574d0594107af",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0-dev.8"
+      "version": "1.0.0-dev.12"
     },
     "riverpod_annotation": {
       "dependency": "direct main",
       "description": {
         "name": "riverpod_annotation",
-        "sha256": "cc1474bc2df55ec3c1da1989d139dcef22cd5e2bd78da382e867a69a8eca2e46",
+        "sha256": "322e56ad198928ef26ba240f85421bfff2493bd65665c887b1299e6386b6206d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "4.0.7"
     },
     "riverpod_generator": {
       "dependency": "direct dev",
       "description": {
         "name": "riverpod_generator",
-        "sha256": "e43b1537229cc8f487f09b0c20d15dba840acbadcf5fc6dad7ad5e8ab75950dc",
+        "sha256": "c94dcb8b60ff4805d2bb8cacca969c48237bcb563e2ab0b5afb50204470c7636",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0+1"
+      "version": "4.0.9"
     },
     "rust_lib_mangayomi": {
       "dependency": "direct main",
@@ -2030,16 +2045,6 @@
       "source": "hosted",
       "version": "2.0.6"
     },
-    "screen_brightness": {
-      "dependency": "direct main",
-      "description": {
-        "name": "screen_brightness",
-        "sha256": "e0edf92c08889e8f493cde291e7c687db2b4a1471f2371c074070b75d7c7d79b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.11"
-    },
     "screen_brightness_android": {
       "dependency": "transitive",
       "description": {
@@ -2050,36 +2055,6 @@
       "source": "hosted",
       "version": "2.1.6"
     },
-    "screen_brightness_ios": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_ios",
-        "sha256": "352d355e8523a186ba1e494b74218e5ca96e51975a0630b8ed89fbb7ff609762",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.4"
-    },
-    "screen_brightness_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_macos",
-        "sha256": "b0957237b842d846a84363b69f229b339a8f91faced55041e245b2ebff7b0142",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.4"
-    },
-    "screen_brightness_ohos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_ohos",
-        "sha256": "569a2c97909a50894b81487619eb7654f5358443a5af05f840c19261f49c0940",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.4"
-    },
     "screen_brightness_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -2090,16 +2065,6 @@
       "source": "hosted",
       "version": "2.1.2"
     },
-    "screen_brightness_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_windows",
-        "sha256": "368b9c822e1671de81616e48150006e39eff2a434957e47ee638b09a32b2297c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.2"
-    },
     "screen_retriever": {
       "dependency": "transitive",
       "description": {
@@ -2170,35 +2135,85 @@
       "source": "hosted",
       "version": "7.2.0"
     },
-    "shelf": {
+    "shared_preferences": {
       "dependency": "transitive",
       "description": {
-        "name": "shelf",
-        "sha256": "e7dd780a7ffb623c57850b33f43309312fc863fb6aa3d276a754bb299839ef12",
+        "name": "shared_preferences",
+        "sha256": "1e85e0dccf5b4a016077fea7dfbb4a7cb39c759ac1596fcf60c06deadb7da91f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.2"
+      "version": "2.5.6"
     },
-    "shelf_packages_handler": {
+    "shared_preferences_android": {
       "dependency": "transitive",
       "description": {
-        "name": "shelf_packages_handler",
-        "sha256": "89f967eca29607c933ba9571d838be31d67f53f6e4ee15147d5dc2934fee1b1e",
+        "name": "shared_preferences_android",
+        "sha256": "593034a16e82953ca31145db6c85174286262715f9c5e6a9d8c65ffd9fcdce09",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "2.5.3"
     },
-    "shelf_static": {
+    "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
-        "name": "shelf_static",
-        "sha256": "c87c3875f91262785dade62d135760c2c69cb217ac759485334c5857ad89f6e3",
+        "name": "shared_preferences_foundation",
+        "sha256": "c2c02dd59bd7b3bb6bfb77aa7ad4a7886b24ee40e95dcaea754b83274b567ff5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.3"
+      "version": "2.6.0"
+    },
+    "shared_preferences_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shared_preferences_linux",
+        "sha256": "580abfd40f415611503cae30adf626e6656dfb2f0cee8f465ece7b6defb40f2f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.1"
+    },
+    "shared_preferences_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shared_preferences_platform_interface",
+        "sha256": "649dc798a33931919ea356c4305c2d1f81619ea6e92244070b520187b5140ef9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.2"
+    },
+    "shared_preferences_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shared_preferences_web",
+        "sha256": "c49bd060261c9a3f0ff445892695d6212ff603ef3115edbb448509d407600019",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.3"
+    },
+    "shared_preferences_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shared_preferences_windows",
+        "sha256": "94ef0f72b2d71bc3e700e025db3710911bd51a71cefb65cc609dd0d9a982e3c1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.1"
+    },
+    "shelf": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shelf",
+        "sha256": "e75e9cf311d7fd712048038cc17c25199c38536c20330d53e7db058b543d5a48",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.3"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -2210,6 +2225,15 @@
       "source": "hosted",
       "version": "3.0.0"
     },
+    "shiori": {
+      "dependency": "direct main",
+      "description": {
+        "path": "packages/shiori",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.1.0"
+    },
     "simple_gesture_detector": {
       "dependency": "transitive",
       "description": {
@@ -2230,31 +2254,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "a603f1fb984a7391ae5978d1b92bfaaa08b350dca5c825256f925818f7943bf5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.2.4"
-    },
-    "source_map_stack_trace": {
-      "dependency": "transitive",
-      "description": {
-        "name": "source_map_stack_trace",
-        "sha256": "c0713a43e323c3302c2abe2a1cc89aa057a387101ebd280371d6a6c9fa68516b",
+        "sha256": "833ea7d15b5be79949d3d6c077da0267a0bd93c16897b36a771395a91e63086e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
-    },
-    "source_maps": {
-      "dependency": "transitive",
-      "description": {
-        "name": "source_maps",
-        "sha256": "14c2945847669b44089bb1222f66873d7ff7103c58911917f2a63c5a62327898",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.10.14"
+      "version": "4.3.1"
     },
     "source_span": {
       "dependency": "transitive",
@@ -2330,11 +2334,11 @@
       "dependency": "transitive",
       "description": {
         "name": "synchronized",
-        "sha256": "397b146f97613b83d84bdccb439bc8d0f3aebb6c1d14a9641e6f24201c490b2d",
+        "sha256": "b3d516dbd3757ff2a458735e4f6cbac9ff261f576f6e87bcb17feabb39e657c5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.2"
+      "version": "3.5.0"
     },
     "table_calendar": {
       "dependency": "direct main",
@@ -2356,35 +2360,15 @@
       "source": "hosted",
       "version": "1.2.2"
     },
-    "test": {
-      "dependency": "transitive",
-      "description": {
-        "name": "test",
-        "sha256": "ca578dc12bb8b2f40b67b7d3bd2fac4f31c01a6ff7130a14e2597b919934507f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.31.1"
-    },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
-    },
-    "test_core": {
-      "dependency": "transitive",
-      "description": {
-        "name": "test_core",
-        "sha256": "d2e98ec12998368dc59ddd47ab709f2cd55acd6b66dc7db764455a44082f4bc5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.6.18"
+      "version": "0.7.14"
     },
     "time": {
       "dependency": "transitive",
@@ -2430,11 +2414,11 @@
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
@@ -2530,11 +2514,11 @@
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
     "volume_controller": {
       "dependency": "transitive",
@@ -2580,11 +2564,11 @@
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
@@ -2606,16 +2590,6 @@
       "source": "hosted",
       "version": "3.0.3"
     },
-    "webkit_inspection_protocol": {
-      "dependency": "transitive",
-      "description": {
-        "name": "webkit_inspection_protocol",
-        "sha256": "87d3f2333bb240704cd3f1c6b5b7acd8a10e7f0bc28c28dcf14e782014f4a572",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.1"
-    },
     "win32": {
       "dependency": "direct main",
       "description": {
@@ -2650,11 +2624,11 @@
       "dependency": "transitive",
       "description": {
         "name": "window_to_front",
-        "sha256": "14fad8984db4415e2eeb30b04bb77140b180e260d6cb66b26de126a8657a9241",
+        "sha256": "fe896421a872360fe38b40ab3371f94fd7ae24bd0413a0b9bbfd14e27d8cba5a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.4"
+      "version": "1.0.0"
     },
     "windows_file_picker": {
       "dependency": "transitive",
@@ -2738,7 +2712,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.5 <4.0.0",
-    "flutter": ">=3.47.0"
+    "dart": ">=3.14.0 <4.0.0",
+    "flutter": ">=3.50.0"
   }
 }
