From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 2.0.7.2 -> 2.0.9.2
Date: Mon, 22 Jun 2026 17:29:30 +0000
Message-ID: <534320.patch.7ac84f60db4a@nixpkgs.nixlore.dev>
In-Reply-To: <534320@nixpkgs.nixlore.dev>
References: <534320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534320/commits/7ac84f60db4a8610ae613c09836aed5870fbc895
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/pi/piliplus/git-hashes.json   |  35 +-
 pkgs/by-name/pi/piliplus/package.nix       |   6 +-
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 437 +++++++--------------
 pkgs/by-name/pi/piliplus/src-info.json     |   8 +-
 4 files changed, 178 insertions(+), 308 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index dd907060b689..e21144d289c8 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,25 +1,30 @@
 {
-  "canvas_danmaku": "sha256-XbOYi66WU6hV6Q2FnMC8HxFcY1MxAhyyJr4K+gCPEX4=",
-  "chat_bottom_container": "sha256-+R1MiDMO4onCMXiJ7MJtJVAwyEJcikTyONwp+HibqA0=",
+  "audio_service": "sha256-ZoblGqxzeu1oCCCfv8RDfvV3UR9SK0oLw/iIKMIqIa0=",
+  "cached_network_image_ce": "sha256-fFW5JdskLpDVQDMzwlR6/AgfgPaz91Kl9ZhuFJFSjwM=",
+  "cached_network_image_platform_interface_ce": "sha256-fFW5JdskLpDVQDMzwlR6/AgfgPaz91Kl9ZhuFJFSjwM=",
+  "canvas_danmaku": "sha256-JGbWwe/uR+QMvSVlEZ3k1W7FFkiFJK3sV3+1Lyubmcw=",
+  "catcher_2": "sha256-feYZPwU9T8aWrFi+s4/JX8Ng3xsuAXdyX3YaSw02zcw=",
+  "chat_bottom_container": "sha256-ZF8sk0zavedI7RF+blff1S+0vmBBQJVY0ws7y3k1Fqs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
   "extended_nested_scroll_view": "sha256-ocjIy7gpCikoqRMqY4oGw/p9YaQ2v2clhon2pIzTXk4=",
-  "file_picker": "sha256-qbbO532AN54xpJSQhZ9F2yVN6fmKWcz3x8jPzMiIetE=",
-  "floating": "sha256-0Xd9dsXJCQ/r/8Nb16oM+M8Jdw+r4QzGmU++HpqF/v0=",
-  "flutter_smart_dialog": "sha256-sehrQraEWmYvUd9pdG4l3edbtR4yTcJOqPbuhzIrih4=",
+  "file_picker": "sha256-IVxQnT7e+ovk7meKnMv2wFWHJQlFbC9+DK2IYF4UWVc=",
+  "flutter_inappwebview_android": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
+  "flutter_inappwebview_windows": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
+  "flutter_smart_dialog": "sha256-Vq2SQ7TpM/TWaz5MrNUrc+4ANKQr0coA6hXbATTeKHc=",
   "flutter_sortable_wrap": "sha256-Qj9Lzh+pJy+vHznGt5M3xwoJtaVtt00fxm4JJXL4bFI=",
   "font_awesome_flutter": "sha256-EcrAmglNHxm16gWTi4nYbTfKx0CCprllIyvlvYlz8wY=",
   "get": "sha256-zQ2m29nKCEjGvresMaDBo1oYfQ6WrFVbMSitcGmxyhU=",
+  "jnigen": "sha256-HN5DNy0wbe/fJ54BXHrdKdSr1F5qYIAOb99DNnNA898=",
   "material_design_icons_flutter": "sha256-t2ENlgb3ZRIc6jvufVwKGcty+3Te6/+XP10YDBrosYM=",
-  "media_kit": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "media_kit_libs_android_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "media_kit_libs_ios_video": "sha256-mB3GN5Sc4oxUaW7xOgORaRzP9hKcRpcPxhmraKs/AMg=",
-  "media_kit_libs_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "media_kit_libs_windows_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "media_kit_native_event_loop": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "media_kit_video": "sha256-tly3av5ojuasf+bXkOzLImcEm9oP25Y2flQDMV21T1s=",
-  "native_device_orientation": "sha256-8abnUV7ZTAo0DAjekf353ey6xFvxfilTfbQOUWIahtk=",
-  "screen_brightness_android": "sha256-iKH0yi89HxEe+yNpFvMpL7jJ5X6AbfeSBz3adIGkFtY=",
-  "screen_brightness_platform_interface": "sha256-iKH0yi89HxEe+yNpFvMpL7jJ5X6AbfeSBz3adIGkFtY=",
+  "media_kit": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_libs_android_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_libs_ios_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_libs_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_libs_windows_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_native_event_loop": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "native_device_orientation": "sha256-yVO1rf3kPn1WDwRgwGwVqrxJREHN41vN7FC4lJPyaIc=",
+  "screen_brightness_android": "sha256-vjxbXndi9Mm8ZnEd/w6V4/h8RVvj264Ybm5oW5Mf8ag=",
   "super_sliver_list": "sha256-G24uRql1aIc1TDJwKqwQ72Pi4YbJybMn6lxOUySSDwk=",
   "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE=",
   "window_manager": "sha256-UAN3uOXKMfWk+G9GTHyhD2dGDojKA76mGbUR+EFc2Qo="
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index a4d2b83478df..8d579ede2b83 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  flutter341,
+  flutter344,
   makeDesktopItem,
   copyDesktopItems,
   alsa-lib,
@@ -14,9 +14,9 @@
 let
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "2.0.7.2";
+  version = "2.0.9.2";
 in
-flutter341.buildFlutterApplication {
+flutter344.buildFlutterApplication {
   pname = "piliplus";
   inherit version;
 
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index 544c1c2ab446..c29ad4846a31 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -4,21 +4,21 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "8d7ff3948166b8ec5da0fbb5962000926b8e02f2ed9b3e51d1738905fbd4c98d",
+        "sha256": "cd6add6f846f35fb79f3c315296703c1a24f3cfd7f4739d91a74961c1c7e9f1b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "93.0.0"
+      "version": "100.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "de7148ed2fcec579b19f122c1800933dfa028f6d9fd38a152b04b1516cec120b",
+        "sha256": "6ba98576948803398b69e3a444df24eacdbe12ed699c7014e120ea38552debbf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.1"
+      "version": "13.0.0"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -34,11 +34,11 @@
       "dependency": "direct main",
       "description": {
         "name": "app_links",
-        "sha256": "3462d9defc61565fde4944858b59bec5be2b9d5b05f20aed190adb3ad08a7abc",
+        "sha256": "4ec328cd9fd51fd0e7eb8870a9612c1fde0f091901932238c4f4e60b5f7f1315",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.0"
+      "version": "7.1.2"
     },
     "app_links_linux": {
       "dependency": "transitive",
@@ -54,11 +54,11 @@
       "dependency": "transitive",
       "description": {
         "name": "app_links_platform_interface",
-        "sha256": "05f5379577c513b534a29ddea68176a4d4802c46180ee8e2e966257158772a3f",
+        "sha256": "78a18580eecac98108d1eef52a7db668bc317714f5205e616973363326efe333",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.0.3"
     },
     "app_links_web": {
       "dependency": "transitive",
@@ -113,11 +113,12 @@
     "audio_service": {
       "dependency": "direct main",
       "description": {
-        "name": "audio_service",
-        "sha256": "cb122c7c2639d2a992421ef96b67948ad88c5221da3365ccef1031393a76e044",
-        "url": "https://pub.dev"
+        "path": "audio_service",
+        "ref": "main",
+        "resolved-ref": "81cf56d5a8b8e9c8aa5a4c9396aebe094e09622f",
+        "url": "https://github.com/bggRGjQaUbCoE/audio_service.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.18.18"
     },
     "audio_service_platform_interface": {
@@ -250,42 +251,34 @@
       "source": "hosted",
       "version": "8.12.6"
     },
-    "cached_network_image": {
+    "cached_network_image_ce": {
       "dependency": "direct main",
       "description": {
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
+        "path": "cached_network_image",
+        "ref": "develop",
+        "resolved-ref": "5b79ff9f53a9a55b57d4d6fc52eb529fdfdb30d7",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
-      "source": "hosted",
-      "version": "4.1.1"
+      "source": "git",
+      "version": "4.6.4"
     },
-    "cached_network_image_web": {
+    "cached_network_image_platform_interface_ce": {
       "dependency": "transitive",
       "description": {
-        "name": "cached_network_image_web",
-        "sha256": "980842f4e8e2535b8dbd3d5ca0b1f0ba66bf61d14cc3a17a9b4788a3685ba062",
-        "url": "https://pub.dev"
+        "path": "cached_network_image_platform_interface",
+        "ref": "5b79ff9f53a9a55b57d4d6fc52eb529fdfdb30d7",
+        "resolved-ref": "5b79ff9f53a9a55b57d4d6fc52eb529fdfdb30d7",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
-      "source": "hosted",
-      "version": "1.3.1"
+      "source": "git",
+      "version": "5.2.0"
     },
     "canvas_danmaku": {
       "dependency": "direct main",
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "af10fe3cd4d1f7071988f4d9d13cc17616f4de30",
+        "resolved-ref": "697d4516df2fc3ba7417c7ce9aba079d34ba13e5",
         "url": "https://github.com/bggRGjQaUbCoE/canvas_danmaku.git"
       },
       "source": "git",
@@ -294,11 +287,12 @@
     "catcher_2": {
       "dependency": "direct main",
       "description": {
-        "name": "catcher_2",
-        "sha256": "ac9dd03230fa4058d14d46450335ca3c40564f734d793e52f81053f3cbf95009",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "dev",
+        "resolved-ref": "9138d8d2aeefc564efd2f35fde3f54ad1b7e89a7",
+        "url": "https://github.com/My-Responsitories/catcher_2.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "2.1.9"
     },
     "characters": {
@@ -315,12 +309,12 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/chat_bottom_container",
-        "ref": "main",
-        "resolved-ref": "dba2bf10db4a6f89564d9be63ce17b18f0f7e3e5",
+        "ref": "dev",
+        "resolved-ref": "227fe87aeedcd53573b17d6a6e5c08834fbc4e45",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_chat_packages.git"
       },
       "source": "git",
-      "version": "0.3.2"
+      "version": "0.5.0"
     },
     "checked_yaml": {
       "dependency": "transitive",
@@ -332,6 +326,16 @@
       "source": "hosted",
       "version": "2.0.4"
     },
+    "cli_config": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cli_config",
+        "sha256": "ac20a183a07002b700f0c25e61b7ee46b23c309d76ab7b7640a028f18e4d99ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
     "cli_util": {
       "dependency": "transitive",
       "description": {
@@ -356,11 +360,11 @@
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "83ccdaa064c980b5596c35dd64a8d3ecc68620174ab9b90b6343b753aa721687",
+        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.2.1"
     },
     "collection": {
       "dependency": "direct main",
@@ -446,21 +450,21 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "29f7ecc274a86d32920b1d9cfc7502fa87220da41ec60b55f329559d5732e2b2",
+        "sha256": "59d53ef8eaed9d288ed9767618e2b31c4fa0383a127db59d5eb2e737a7638a60",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.7"
+      "version": "3.1.9"
     },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "d0c98dcd4f5169878b6cf8f6e0a52403a9dff371a3e2f019697accbf6f44a270",
+        "sha256": "0ce9b0a839e6dee59a37a623d2fc26a35bbbe6404213e419b0d6411023d62645",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
+      "version": "0.7.14"
     },
     "desktop_webview_window": {
       "dependency": "direct main",
@@ -507,11 +511,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dio_http2_adapter",
-        "sha256": "79f3d69b155b92a786c8734bd11860390b986210d4e07cbb6a5c8c806a7187b2",
+        "sha256": "c56522c50bb3bab7e3ca77c153b0f03ae672a87d8c32e46be8f2868693ec9f0a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.7.0"
+      "version": "2.7.1"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
@@ -649,11 +653,11 @@
       "description": {
         "path": ".",
         "ref": "dev",
-        "resolved-ref": "8cf6cfa7078aa69c2c7b08d9ad636a1040456852",
+        "resolved-ref": "8a987e491225341839bafb3d3171c4b2d797ef73",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_file_picker.git"
       },
       "source": "git",
-      "version": "12.0.0-beta.3"
+      "version": "12.0.0-beta.6"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -725,33 +729,12 @@
       "source": "hosted",
       "version": "4.0.1"
     },
-    "floating": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "version-3",
-        "resolved-ref": "a66ec0b9dabde6b5880a3f4f3425e57842a38e51",
-        "url": "https://github.com/bggRGjQaUbCoE/floating.git"
-      },
-      "source": "git",
-      "version": "3.0.0"
-    },
     "flutter": {
       "dependency": "direct main",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_cache_manager": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_cache_manager",
-        "sha256": "400b6592f16a4409a7f2bb929a9a7e38c72cceb8ffb99ee57bbf2cb2cecf8386",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.4.1"
-    },
     "flutter_displaymode": {
       "dependency": "direct main",
       "description": {
@@ -783,13 +766,14 @@
       "version": "6.1.5"
     },
     "flutter_inappwebview_android": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "flutter_inappwebview_android",
-        "sha256": "62557c15a5c2db5d195cb3892aab74fcaec266d7b86d59a6f0027abd672cddba",
-        "url": "https://pub.dev"
+        "path": "flutter_inappwebview_android",
+        "ref": "v6.1.5",
+        "resolved-ref": "0bfa46dfff87f0d9e9d5e13cbd5c4a7c7310f8c9",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_inappwebview.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "1.1.3"
     },
     "flutter_inappwebview_internal_annotations": {
@@ -843,13 +827,14 @@
       "version": "1.1.2"
     },
     "flutter_inappwebview_windows": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "flutter_inappwebview_windows",
-        "sha256": "8b4d3a46078a2cdc636c4a3d10d10f2a16882f6be607962dbfff8874d1642055",
-        "url": "https://pub.dev"
+        "path": "flutter_inappwebview_windows",
+        "ref": "v6.1.5",
+        "resolved-ref": "0bfa46dfff87f0d9e9d5e13cbd5c4a7c7310f8c9",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_inappwebview.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.6.0"
     },
     "flutter_launcher_icons": {
@@ -878,42 +863,32 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_mailer": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_mailer",
-        "sha256": "149e51d4e3ba12f8b61e1923ff4304f308acb856b92e9d09326bec6a1ad943d6",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.1"
-    },
     "flutter_native_splash": {
       "dependency": "direct dev",
       "description": {
         "name": "flutter_native_splash",
-        "sha256": "4fb9f4113350d3a80841ce05ebf1976a36de622af7d19aca0ca9a9911c7ff002",
+        "sha256": "9db4b80b044e9af17cc4b1272137fc7ace0054d879ef8210a76adc34aaf4cdff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.7"
+      "version": "2.4.8"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "38d1c268de9097ff59cf0e844ac38759fc78f76836d37edad06fa21e182055a0",
+        "sha256": "3854fe5e3bff0b113c658f260b90c95dea17c92db0f2addeac2e343dd9969785",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.34"
+      "version": "2.0.35"
     },
     "flutter_smart_dialog": {
       "dependency": "direct main",
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "b87bda5672e1c8494853bb44bbf08515ef748bca",
+        "resolved-ref": "1dbede0ee22f161ec2c928e1e82f0ae9339a097d",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_smart_dialog.git"
       },
       "source": "git",
@@ -950,11 +925,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_volume_controller",
-        "sha256": "22edb0993ad03ecbc8d1164daeb5b39d798d409625db692675a86889403b1532",
+        "sha256": "78297fd48ce6330d39a11a4c1ae219a3256249f99dec34cfbe9323d2cbb5ebb9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.4"
+      "version": "2.0.1"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -962,16 +937,6 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "fluttertoast": {
-      "dependency": "transitive",
-      "description": {
-        "name": "fluttertoast",
-        "sha256": "144ddd74d49c865eba47abe31cbc746c7b311c82d6c32e571fd73c4264b740e2",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "9.0.0"
-    },
     "font_awesome_flutter": {
       "dependency": "direct main",
       "description": {
@@ -1014,16 +979,6 @@
       "source": "hosted",
       "version": "2.3.2"
     },
-    "gt3_flutter_plugin": {
-      "dependency": "direct main",
-      "description": {
-        "name": "gt3_flutter_plugin",
-        "sha256": "9cf4070f3f1811b7aa7a1daebdec5886dbda8e64f932a713dab21d8128d7dad2",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.1"
-    },
     "gtk": {
       "dependency": "transitive",
       "description": {
@@ -1048,11 +1003,11 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "025f060e86d2d4c3c47b56e33caf7f93bf9283340f26d23424ebcfccf34f621e",
+        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "2.0.2"
     },
     "html": {
       "dependency": "direct main",
@@ -1158,11 +1113,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_android",
-        "sha256": "d5b3e1774af29c9ab00103afb0d4614070f924d2e0057ac867ec98800114793f",
+        "sha256": "6f3a1995eafb000333174fae92202622033b0ee7fd917a6cd3730295264df84a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+17"
+      "version": "0.8.13+19"
     },
     "image_picker_for_web": {
       "dependency": "transitive",
@@ -1255,7 +1210,7 @@
       "version": "0.6.1"
     },
     "jni": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "jni",
         "sha256": "c2230682d5bc2362c1c9e8d3c7f406d9cbba23ab3f2e203a025dd47e0fb2e68f",
@@ -1274,6 +1229,17 @@
       "source": "hosted",
       "version": "1.0.1"
     },
+    "jnigen": {
+      "dependency": "direct dev",
+      "description": {
+        "path": "pkgs/jnigen",
+        "ref": "HEAD",
+        "resolved-ref": "496f2f0bbe583307a7d5ce4c33e81f0797cb65fe",
+        "url": "https://github.com/dart-lang/native.git"
+      },
+      "source": "git",
+      "version": "0.17.0-wip"
+    },
     "js": {
       "dependency": "transitive",
       "description": {
@@ -1288,11 +1254,11 @@
       "dependency": "direct main",
       "description": {
         "name": "json_annotation",
-        "sha256": "cb09e7dac6210041fad964ed7fbee004f14258b4eca4040f72d1234062ace4c8",
+        "sha256": "2a743920d81b7910627f68ee2c9ac1fc0bfee32b9fc3403587d7c6791ca12f80",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.11.0"
+      "version": "4.12.0"
     },
     "leak_tracker": {
       "dependency": "transitive",
@@ -1374,16 +1340,6 @@
       "source": "hosted",
       "version": "1.3.0"
     },
-    "mailer": {
-      "dependency": "transitive",
-      "description": {
-        "name": "mailer",
-        "sha256": "7b8691b080809ea1b2fa2f1b0d49c7c089fb328bd23e68aa5818b9cf5f4b420d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.1.0"
-    },
     "matcher": {
       "dependency": "transitive",
       "description": {
@@ -1430,7 +1386,7 @@
       "description": {
         "path": "media_kit",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1441,7 +1397,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1451,9 +1407,9 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "dev",
-        "resolved-ref": "547999bfb8b5cae9f9aca6125f46fd7cb500e994",
-        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
+        "ref": "version_1.2.5",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
@@ -1483,7 +1439,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1494,7 +1450,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1505,7 +1461,7 @@
       "description": {
         "path": "media_kit_native_event_loop",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1516,7 +1472,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "14c3ee41df4f51292b89eaf8f8c97420220fe136",
+        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1536,11 +1492,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394",
+        "sha256": "1741988757a65eb6b36abe716829688cf01910bbf91c34354ff7ec1c3de2b349",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.17.0"
+      "version": "1.18.0"
     },
     "mime": {
       "dependency": "direct main",
@@ -1557,22 +1513,12 @@
       "description": {
         "path": ".",
         "ref": "master",
-        "resolved-ref": "a987a459f17af0002397e49800ba4f68912b375c",
+        "resolved-ref": "7be186c79adca7d3ff5abc34bc75d171c68c2694",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_native_device_orientation.git"
       },
       "source": "git",
       "version": "2.0.5"
     },
-    "native_toolchain_c": {
-      "dependency": "transitive",
-      "description": {
-        "name": "native_toolchain_c",
-        "sha256": "6ba77bb18063eebe9de401f5e6437e95e1438af0a87a3a39084fbd37c90df572",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.17.6"
-    },
     "nm": {
       "dependency": "transitive",
       "description": {
@@ -1587,11 +1533,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "100a1c87616ab6ed41ec263b083c0ef3261ee6cd1dc3b0f35f8ddfa4f996fe52",
+        "sha256": "6cb691c686fa2838c6deb34980d426145c2a5d537491cb83d463c33cdbc726ed",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.3.0"
+      "version": "9.4.1"
     },
     "octo_image": {
       "dependency": "transitive",
@@ -1727,11 +1673,11 @@
       "dependency": "direct main",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "f000131e755c54cf4d84a5d8bd6e4149e262cc31c5a8b1d698de1ac85fa41023",
+        "sha256": "e20daf680eef1ca62ffe8c8c526b778cc386d50137c77ac71c8ec9c88c13fb9d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.7"
+      "version": "9.4.9"
     },
     "permission_handler_platform_interface": {
       "dependency": "direct main",
@@ -1843,16 +1789,6 @@
       "source": "hosted",
       "version": "1.5.0"
     },
-    "punycoder": {
-      "dependency": "transitive",
-      "description": {
-        "name": "punycoder",
-        "sha256": "aed79c05986a18782caa9bad649a4a786e840e1baaf6a2e1aa3a25d143d28e6e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
     "qr": {
       "dependency": "transitive",
       "description": {
@@ -1884,7 +1820,7 @@
       "version": "0.6.0"
     },
     "rxdart": {
-      "dependency": "direct overridden",
+      "dependency": "transitive",
       "description": {
         "name": "rxdart",
         "sha256": "5c3004a4a8dbb94bd4bf5412a4def4acdaa12e12f269737a5751369e12d1a962",
@@ -1897,25 +1833,25 @@
       "dependency": "direct main",
       "description": {
         "name": "saver_gallery",
-        "sha256": "3f983d4be63aff52523c3e097a9b00ce9ab8444f9a982c878cde9d0359f4681d",
+        "sha256": "dcecd87113ffcb0eb467bb0ef5ed8f6dd894e26ff3dfd5822624281e7d2cb894",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.1"
+      "version": "5.1.0"
     },
     "screen_brightness_android": {
       "dependency": "direct overridden",
       "description": {
         "path": "screen_brightness_android",
-        "ref": "dev",
-        "resolved-ref": "9823a66d9a0af8d9f5d0d9e98f87bb17e399235e",
+        "ref": "main",
+        "resolved-ref": "239b9e4595f257184c8afcaf21167f8667ba367d",
         "url": "https://github.com/bggRGjQaUbCoE/screen_brightness.git"
       },
       "source": "git",
-      "version": "2.1.4"
+      "version": "2.1.5"
     },
     "screen_brightness_ios": {
-      "dependency": "direct overridden",
+      "dependency": "transitive",
       "description": {
         "name": "screen_brightness_ios",
         "sha256": "0792d8f98852558f831b4b75241c46047b884598b3f4d982b37dc2dd43e2b2e1",
@@ -1927,73 +1863,62 @@
     "screen_brightness_platform_interface": {
       "dependency": "direct main",
       "description": {
-        "path": "screen_brightness_platform_interface",
-        "ref": "dev",
-        "resolved-ref": "9823a66d9a0af8d9f5d0d9e98f87bb17e399235e",
-        "url": "https://github.com/bggRGjQaUbCoE/screen_brightness.git"
+        "name": "screen_brightness_platform_interface",
+        "sha256": "59d50850d6735d677780fc7359c8e997d0ff6df91c8465161c9e617a7b0a11d8",
+        "url": "https://pub.dev"
       },
-      "source": "git",
+      "source": "hosted",
       "version": "2.1.1"
     },
     "screen_retriever": {
       "dependency": "direct main",
       "description": {
         "name": "screen_retriever",
-        "sha256": "570dbc8e4f70bac451e0efc9c9bb19fa2d6799a11e6ef04f946d7886d2e23d0c",
+        "sha256": "42cc3b402a0f67d2455a0d067553d0f13453f6a008d98eababf8b63958d506bd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_linux": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_linux",
-        "sha256": "f7f8120c92ef0784e58491ab664d01efda79a922b025ff286e29aa123ea3dd18",
+        "sha256": "2a476f1a5538065bc5badf376cfdc83d6ecf07d77eb2391b9c2bff5a76970048",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_macos": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_macos",
-        "sha256": "71f956e65c97315dd661d71f828708bd97b6d358e776f1a30d5aa7d22d78a149",
+        "sha256": "b5abb900fcb86614ff10b738b34e37b9e1d03b0447280668e2bc8a98bdc7bd59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_platform_interface",
-        "sha256": "ee197f4581ff0d5608587819af40490748e1e39e648d7680ecf95c05197240c0",
+        "sha256": "3af22d926bedf20c2caa308eea376776451a3af125919ce072e56525fded8901",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_windows": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_windows",
-        "sha256": "449ee257f03ca98a57288ee526a301a430a344a161f9202b4fcc38576716fe13",
+        "sha256": "c44b38a4c4bab34af259180a70a4eee1e29384e7b82e627c9faa68afcdab2e73",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
-    },
-    "sentry": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sentry",
-        "sha256": "f04095a25ff02b202a914174c73ec309570aa93d61098cb4a0a9e715b4aaa465",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "9.20.0"
+      "version": "0.2.1"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -2029,11 +1954,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "e8d4762b1e2e8578fc4d0fd548cebf24afd24f49719c08974df92834565e2c53",
+        "sha256": "93ae5884a9df5d3bb696825bceb3a17590754548b5d740eba51500afc8d088f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.23"
+      "version": "2.4.26"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
@@ -2131,56 +2056,6 @@
       "source": "hosted",
       "version": "1.10.2"
     },
-    "sqflite": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite",
-        "sha256": "564cfed0746fe53140c23b70b308e045c3b31f17778f2f326ccb7d804ea0250a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.2+1"
-    },
-    "sqflite_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite_android",
-        "sha256": "881e28efdcc9950fd8e9bb42713dcf1103e62a2e7168f23c9338d82db13dec40",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.2+3"
-    },
-    "sqflite_common": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite_common",
-        "sha256": "f8a08a13fb8f0f8c590df89d745000bed44a673ed94bac846739e1a016875c21",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.5.7"
-    },
-    "sqflite_darwin": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite_darwin",
-        "sha256": "279832e5cde3fe99e8571879498c9211f3ca6391b0d818df4e17d9fff5c6ccb3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.2"
-    },
-    "sqflite_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sqflite_platform_interface",
-        "sha256": "8dd4515c7bdcae0a785b0062859336de775e8c65db81ae33dd5445f35be61920",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.0"
-    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
@@ -2236,11 +2111,11 @@
       "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "63896c27e81b28f8cb4e69ead0d3e8f03f1d1e5fc531a3e579cabed6a2c7c9e5",
+        "sha256": "93b153dcb6a26dcddee6ca087dd634b53e38c10b5aa163e8e49501a776456153",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.0+1"
+      "version": "3.4.1"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2256,21 +2131,21 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "8161c84903fd860b26bfdefb7963b3f0b68fee7adea0f59ef805ecca346f0c7a",
+        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.10"
+      "version": "0.7.11"
     },
     "tray_manager": {
       "dependency": "direct main",
       "description": {
         "name": "tray_manager",
-        "sha256": "c5fd83b0ae4d80be6eaedfad87aaefab8787b333b8ebd064b0e442a81006035b",
+        "sha256": "1a659b08baa6e9b91ef8ce16eda37740de398be1c4cf322b8a1ddfef25c68c5a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2"
+      "version": "0.5.3"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -2292,16 +2167,6 @@
       "source": "hosted",
       "version": "2.3.1"
     },
-    "unorm_dart": {
-      "dependency": "transitive",
-      "description": {
-        "name": "unorm_dart",
-        "sha256": "0c69186b03ca6addab0774bcc0f4f17b88d4ce78d9d4d8f0619e30a99ead58e7",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.3.2"
-    },
     "upower": {
       "dependency": "transitive",
       "description": {
@@ -2326,11 +2191,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "3bb000251e55d4a209aa0e2e563309dc9bb2befea2295fd0cec1f51760aac572",
+        "sha256": "b413d49b73867ac08dd2f9890efd3cc11f2a0e577618d50843440a1fb3776c32",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.29"
+      "version": "6.3.32"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
@@ -2406,11 +2271,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "4d35a36400983c3457c289d4d553b5308f506ea84f7e51c7a564651b5525209a",
+        "sha256": "2306c03da2ba81724afeb589c351ebbc0aa7d86005925be8f8735856dbe5e42d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "1.2.2"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2426,11 +2291,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "98e7e94de127b46a86ef46197fff84ff99f3d3b80a708390d717ad731efef598",
+        "sha256": "7ee12e6dffe0fc8e755179d6d91b3b34f5924223fc104d85572ef9180d73d172",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.2"
+      "version": "1.2.5"
     },
     "vector_math": {
       "dependency": "direct main",
@@ -2466,11 +2331,11 @@
       "dependency": "direct main",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "2b09acadd7a2862d33c3577e77e7a2aabb684f47ccca1711f1413bd7307a6a72",
+        "sha256": "824c5bba0f800e86d32e57d3d1843c531f090005cc89d9a837933e6601093d53",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.6.1"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
@@ -2544,14 +2409,14 @@
       "version": "1.2.2"
     },
     "win32": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "win32",
-        "sha256": "a1fc9eb9248baa05dfc12ed5b66e377b3e23f095eec078e0371622b9033810d9",
+        "sha256": "ba6f4bba816c8d7e3c1580e170f3786d216951cc6b94babc3b814c08d2cb2738",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.2.0"
+      "version": "6.3.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -2606,7 +2471,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.11.0 <4.0.0",
-    "flutter": "3.41.9"
+    "dart": ">=3.12.0 <4.0.0",
+    "flutter": "3.44.2"
   }
 }
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index 8165c9470dd4..c5ba8bda0344 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "ad6c0e0d157650a76d22c3634cd93f433ed6eeb0",
-  "revCount": 4956,
-  "commitDate": 1778812800,
-  "hash": "sha256-yLbivIJHYtRfmlAeR78GY6+9vKZtLePc0uID/JxgHng="
+  "rev": "2536350ccfc87b9d5d23c564e3d4c8adbd175820",
+  "revCount": 5051,
+  "commitDate": 1781325010,
+  "hash": "sha256-11Fe6oYdrZYwiXBjtKQephO0W1uQuh5/rDcS0lNHaoM="
 }
