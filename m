From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 2.1.6.2 -> 2.2.0.2
Date: Mon, 09 Nov 2026 00:43:40 +0000
Message-ID: <585202.patch.10edb48e5515@nixpkgs.nixlore.dev>
In-Reply-To: <585202@nixpkgs.nixlore.dev>
References: <585202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585202/commits/10edb48e55154a8ecae8a72ff36eb885439173d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/git-hashes.json   |  12 +-
 pkgs/by-name/pi/piliplus/package.nix       |   2 +-
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 294 ++++++++++-----------
 pkgs/by-name/pi/piliplus/src-info.json     |   8 +-
 4 files changed, 153 insertions(+), 163 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index 0ae5df2141be..a48e6f1542a9 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,11 +1,12 @@
 {
   "audio_service": "sha256-BIcWJweiioTVjUjskj8VwoEhO9oWNYRvpScZTvFU/9k=",
   "audio_session": "sha256-9k8a7j8TJmxSl44KfXuUTBFgX71jXV4E9HdV+wTyJLg=",
-  "cached_network_image_ce": "sha256-+zZONmYor8LcoKrZSuVen/z4a5O82i4JSdpb1yZIMsc=",
-  "cached_network_image_platform_interface_ce": "sha256-+zZONmYor8LcoKrZSuVen/z4a5O82i4JSdpb1yZIMsc=",
+  "cached_network_image_ce": "sha256-/E03G8UmQoPCyCT/upWirsQ0ul4KspDIeAPICX1yawA=",
+  "cached_network_image_platform_interface_ce": "sha256-/E03G8UmQoPCyCT/upWirsQ0ul4KspDIeAPICX1yawA=",
   "canvas_danmaku": "sha256-IVIhIzK49yFqIT6MDo4KIzI3fEs8GfwvtiLcHd109ko=",
   "catcher_2": "sha256-CQ2l8iB+/YCrMtEZhCgsUmCl/C1buAj696PQ7KdIGQo=",
-  "chat_bottom_container": "sha256-SUcPEb9eNCsllJ1O+wHXaUt2TuHbIGvxOMTk6GJgcSE=",
+  "chat_bottom_container": "sha256-QnNfpuL5AX46Q/XIZP7xtn2sIXKT65IRqOYq36QU524=",
+  "dlna_dart": "sha256-I1mDwDKCuIG12tgZlml1+NJT0J8oW/NvvUA/4s585LU=",
   "extended_nested_scroll_view": "sha256-HZ4NJbkSBhvNet4i8ZtOI1ThBgWx+I17Dd/UbSERZkk=",
   "flutter_html": "sha256-+AsTeOCEVWSCHm9o+3igt1xVFNaDFycJsqbF6c59RWY=",
   "flutter_inappwebview_android": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
@@ -21,10 +22,9 @@
   "media_kit_libs_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
   "media_kit_libs_windows_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
   "media_kit_native_event_loop": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
-  "media_kit_video": "sha256-4f4QBSi/01xKm/R0hHxV7XjwBnINqjUw0e8vsvQJf/o=",
+  "media_kit_video": "sha256-tMA6lnkmNAZVRl/6QGBdwqo3wS761PCTGTrakNrLOFY=",
   "native_device_orientation": "sha256-yVO1rf3kPn1WDwRgwGwVqrxJREHN41vN7FC4lJPyaIc=",
   "octo_image": "sha256-wWH3nH6uy75eD+jEiyKXjpI/JYkLbZcDqZfdLD6z2rA=",
   "super_sliver_list": "sha256-G24uRql1aIc1TDJwKqwQ72Pi4YbJybMn6lxOUySSDwk=",
-  "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE=",
-  "window_manager": "sha256-goeZVa2GzOaoC2cr5tElrUp/4+oDM/czV8bIKc0o/iY="
+  "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE="
 }
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 087938e3e846..ed43e5c9a72c 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -19,7 +19,7 @@ let
   flutter = flutter347;
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "2.1.6.2";
+  version = "2.2.0.2";
 in
 flutter.buildFlutterApplication {
   pname = "piliplus";
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index 189e7b20e189..b12c6932e572 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -4,31 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "48e48f73a431eb269eec66d243a63a07ed90ef9417a74047a3b98d52338626ad",
+        "sha256": "1c5591cc6f252d5f440d96ab87c03e43504be552a3fa49d7cb7563f04c51fb0a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "109.0.0"
+      "version": "111.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "6d377901d198536b648172974d9d4f277910502cad92193466869cac0ff34990",
+        "sha256": "6c39bd5486a310e56217bed7cb1691377959f31be4227e41750107db7e6dd55c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.5.0"
+      "version": "14.7.0"
     },
     "android_file_picker": {
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "537bce9a43bc6fc08670cb68498251acc6eb9134b86a391b43e1f7c863588388",
+        "sha256": "868183c959e754e915954d8074c20cfa4cfdb4684b35ecc08378437be1a542d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.1.3"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -84,11 +84,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "3aa20c6b5617b632a1b7198dcca3d88065d37232485b9a6c6c14dc8f5357d279",
+        "sha256": "de5ac590b8155e4e676088d714bd41ea620449a6adc0f7950c5073874b287ddb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.4.0"
+      "version": "4.6.0"
     },
     "args": {
       "dependency": "transitive",
@@ -104,11 +104,11 @@
       "dependency": "transitive",
       "description": {
         "name": "asn1lib",
-        "sha256": "9a8f69025044eb466b9b60ef3bc3ac99b4dc6c158ae9c56d25eeccf5bc56d024",
+        "sha256": "cfb3cf6a53158918d52dda61bc26f0cc8612a0d3b9dc29e87eaa3423902ca636",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.5"
+      "version": "1.6.8"
     },
     "async": {
       "dependency": "transitive",
@@ -131,6 +131,16 @@
       "source": "git",
       "version": "0.18.19"
     },
+    "audio_service_mpris": {
+      "dependency": "direct main",
+      "description": {
+        "name": "audio_service_mpris",
+        "sha256": "c30403539b027a6331ac5e2031d00046d7a0a5a0df88cd70665ed509cc1e6903",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0-beta.2"
+    },
     "audio_service_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -206,41 +216,41 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "8a5c5761af8e31748bba3c82f68925ace40f3225c3eea25be9beb57eca7cd7a8",
+        "sha256": "50df3d1558953a0d936401c1687cc41dbc039f9132f538c7bcb2aac2a580ae7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.11"
+      "version": "5.0.0"
     },
     "build_config": {
       "dependency": "transitive",
       "description": {
         "name": "build_config",
-        "sha256": "d466ed2dc9c6cd1d169948879b84ee061eb5e22c64a7c6089879c6296d272a8d",
+        "sha256": "4703a785fbc3c266c5c7518589d0863f6a05078ee33f7ca5aa4b87a56f1cedd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.3"
+      "version": "1.4.0"
     },
     "build_daemon": {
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
-        "sha256": "6feadd32d90a68253c1f7b4fcff76adb4b41ad32a53f8bad835dc65f01ac9dc5",
+        "sha256": "96b9da39a3a8d4365aa1ca6f7655437d80f514ba13d4c21d8408cc8aacb94681",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.16.2"
+      "version": "2.17.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -267,18 +277,18 @@
       "description": {
         "path": "cached_network_image",
         "ref": "develop",
-        "resolved-ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
+        "resolved-ref": "b1597d6d58ad3bc5bcf2d93022bc893add7ce66b",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
       "source": "git",
-      "version": "4.6.4"
+      "version": "4.11.1"
     },
     "cached_network_image_platform_interface_ce": {
       "dependency": "transitive",
       "description": {
         "path": "cached_network_image_platform_interface",
-        "ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
-        "resolved-ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
+        "ref": "b1597d6d58ad3bc5bcf2d93022bc893add7ce66b",
+        "resolved-ref": "b1597d6d58ad3bc5bcf2d93022bc893add7ce66b",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
       "source": "git",
@@ -321,7 +331,7 @@
       "description": {
         "path": "packages/chat_bottom_container",
         "ref": "dev",
-        "resolved-ref": "d2f7b8df63126d9f347c1320de10db15deab06db",
+        "resolved-ref": "a39a5b2a0d108c33608fabd054ea97334d21ad6f",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_chat_packages.git"
       },
       "source": "git",
@@ -371,11 +381,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cnativeapi",
-        "sha256": "251fb93cd7ec205445fa512ee5ddeb0b82b3273d071cfc0784ddffbbdebbf5d3",
+        "sha256": "15c23cf1713a98ceba66d1068e9470621a47e10429c843884ad70ad3600071be",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2"
+      "version": "0.5.7"
     },
     "code_assets": {
       "dependency": "transitive",
@@ -451,11 +461,11 @@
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
@@ -471,21 +481,21 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "ea0b8170b40a86262b2fc21ac0625303f52df209dbf6fccc2b98b27eff44f6ce",
+        "sha256": "e003b87afde18cb396ec15928c7894063d64af04462c68df9a1404c461316dd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.5"
     },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "82ade9fc4273f29ed673e33166944465225b4f7fc5d4aaef48605cc751c18fc1",
+        "sha256": "a0e4f65339b31eb6a9e6a12e14b4682a48d46fbc54a82f4a702396fbdbac63a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.13"
+      "version": "3.1.14"
     },
     "dbus": {
       "dependency": "transitive",
@@ -550,11 +560,12 @@
     "dlna_dart": {
       "dependency": "direct main",
       "description": {
-        "name": "dlna_dart",
-        "sha256": "da607931548720331b7503f72c426fa7fbd19e9144a4778d293c16a5bc186407",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "master",
+        "resolved-ref": "fe347512768400a4309dd73269f104ba65668f07",
+        "url": "https://github.com/suconghou/dlna-dart.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.1.1"
     },
     "dynamic_color": {
@@ -591,11 +602,11 @@
       "dependency": "transitive",
       "description": {
         "name": "equatable",
-        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
+        "sha256": "ea36e500cbf0ec18361deabca755434f73e42fe53c5130021c7e2d6b5ebe1702",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "3.0.0"
     },
     "extended_nested_scroll_view": {
       "dependency": "direct main",
@@ -652,51 +663,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
+        "sha256": "c64036857780d7125f011d543f89eedcb5df61da473668bace4eee9ab875284d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.1.0"
+      "version": "13.3.2"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "3df1dc8e881de9ffd3953c9e482ac5d6e1ffe1e7f7b231b5695543e251ab7918",
+        "sha256": "daeb0219f6279c73eb9c63ae9a566beef04ae13d59b8feba0be2a7f3b258d3d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.4.2"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "sha256": "eb00de71b123e91d3c61f389a05b8cc90f9cbe7e4c88da30ebe2f0442b281b61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.0.3"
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
-        "sha256": "32af8262aca907b02b8970b32328b0312db0b42ba6f930be6d27fde179d59b7d",
+        "sha256": "a2288008280aabe371aff029466b3405e60838e0a1d714767488c59b926c8b8c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.2.0"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -712,11 +723,11 @@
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
@@ -752,11 +763,11 @@
       "dependency": "direct main",
       "description": {
         "name": "fl_chart",
-        "sha256": "b938f77d042cbcd822936a7a359a7235bad8bd72070de1f827efc2cc297ac888",
+        "sha256": "5ed69b8be550c6276c8f0bc25c09704fb061018ed1b1681867ad18fcf477e7b7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.3.0"
     },
     "flex_seed_scheme": {
       "dependency": "direct main",
@@ -959,11 +970,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "35882981abcbfb8c15b286f0cd690ff25bac12d95eff3e25ee207f37d4c42e7f",
+        "sha256": "100c19dcc4ff60083e95a44a6f44f3a1bb887d353c5d86f6a9b688aa3cb46236",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "2.3.2"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -1033,11 +1044,11 @@
       "dependency": "direct main",
       "description": {
         "name": "hive_ce",
-        "sha256": "85d43209e2b4903a95d65d054407ea9ad4989d17b4d47e71732070d41b427c87",
+        "sha256": "8b6eea82b06a7e2bb298a6a279139c45838b82491a66f3972bf609d48681392a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.20.2"
+      "version": "2.22.0"
     },
     "hooks": {
       "dependency": "transitive",
@@ -1083,11 +1094,11 @@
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
@@ -1103,11 +1114,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "0be525eb917b032c7c9c980597c508a255814a858bd8d9abfc9c57e04f3ebf89",
+        "sha256": "89ed75b2f8231fe676808c5564f9590d728024ded7ac782a7ed8474f1c95b72a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.2"
+      "version": "4.12.0"
     },
     "image_cropper": {
       "dependency": "direct main",
@@ -1173,11 +1184,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_ios",
-        "sha256": "4fb88d4350ffc208c2a09fc321db1f80282688716b8cfe10c8c80acc5ae8934a",
+        "sha256": "b8f508306db2bf71141aba2de4ec13456338bf01e13f034bd2594f341a5f8eb2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+10"
+      "version": "0.8.13+14"
     },
     "image_picker_linux": {
       "dependency": "transitive",
@@ -1253,11 +1264,11 @@
       "dependency": "direct main",
       "description": {
         "name": "jni",
-        "sha256": "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d",
+        "sha256": "d8df6dab6847855512fe44dd9032b0bbe34dda7bf7597e41d30750879779813f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.0"
+      "version": "1.1.1"
     },
     "jni_flutter": {
       "dependency": "transitive",
@@ -1434,11 +1445,11 @@
       "dependency": "direct main",
       "description": {
         "name": "material_ui",
-        "sha256": "98ab9eda579ecae623e4b376c603035c5def78ce706f735f30bd632af5814695",
+        "sha256": "feb289df1e5f9ed9522f9fe3d909432a7f7bc76943f16abad09f80a16cd25196",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.9.0"
     },
     "media_kit": {
       "dependency": "direct main",
@@ -1531,7 +1542,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "native",
-        "resolved-ref": "fd8421d21eade4d6d12de137fa7df902fec20292",
+        "resolved-ref": "85f0a69ea66b100882b27a3375c72e5155375343",
         "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
       },
       "source": "git",
@@ -1579,27 +1590,27 @@
       "version": "0.19.5"
     },
     "nativeapi": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "nativeapi",
-        "sha256": "c4625e81f5ce2f4a9044c0ec1bdb38355119ffcf89e24eb20ae9fc5027a01e59",
+        "sha256": "c6155e67d3565b6b36947c376b420f84f0939ce893a2d2a0cf6108441df6dd2e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2"
+      "version": "0.5.7"
     },
     "nativeapi_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "nativeapi_flutter",
-        "sha256": "4feaa68cb5c4fc3b2eeaee1a25e56e2d092178e1c59516d9db5dd34940dcf36c",
+        "sha256": "ddde55e8460e744ae30f51dfdbed4bac2d9f53bcafe71acf595539b5eff87871",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2"
+      "version": "0.5.7"
     },
     "nm": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "nm",
         "sha256": "2c9aae4127bdc8993206464fcc063611e0e36e72018696cd9631023a31b24254",
@@ -1720,7 +1731,7 @@
       "version": "2.2.2"
     },
     "path_provider_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "path_provider_platform_interface",
         "sha256": "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda",
@@ -1743,21 +1754,21 @@
       "dependency": "direct main",
       "description": {
         "name": "permission_handler_android",
-        "sha256": "b1ce660f4d0dcaffdf2605a19544c129fb5adda4e6fd039992ae356c4e437039",
+        "sha256": "baf93fbf80008c240b2cf5e6d62e9495ea7727fe327444d135c44bfff9af6b6e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.1.0"
+      "version": "14.1.1"
     },
     "permission_handler_apple": {
       "dependency": "direct main",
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
     "permission_handler_platform_interface": {
       "dependency": "direct main",
@@ -1823,11 +1834,11 @@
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
     "pretty_qr_code": {
       "dependency": "direct main",
@@ -1873,21 +1884,21 @@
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
     },
     "qr": {
       "dependency": "transitive",
       "description": {
         "name": "qr",
-        "sha256": "5a1d2586170e172b8a8c8470bbbffd5eb0cd38a66c0d77155ea138d3af3a4445",
+        "sha256": "2c0189dca64a3ab08dda7acd7911c89af2374f08eb4eaded3e8ef4609f3b9c8b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "re_highlight": {
       "dependency": "direct main",
@@ -1963,51 +1974,11 @@
       "dependency": "direct main",
       "description": {
         "name": "screen_retriever",
-        "sha256": "ace919117a7520c13a50a6259e60c4a0d4cbe98809468792a91b5c5adada2aa6",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
-    "screen_retriever_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_retriever_linux",
-        "sha256": "7b52006a5ceae1f3d5af7f77188c3290d6e7d8ded16d99809bea84967c65c257",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
-    "screen_retriever_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_retriever_macos",
-        "sha256": "a1489b99cce597c45a54b9aae1cd94c8d4705353b7e0bb2457a6e4de44e0ad8a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
-    "screen_retriever_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_retriever_platform_interface",
-        "sha256": "94a5535277510a63184ca178ce12a1449bc0b38618879aa1c18bf57369c5064a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.2"
-    },
-    "screen_retriever_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_retriever_windows",
-        "sha256": "dafc6922b0bfbf1d48cf3ccbf519b4fff47bdcb820da1728ea6db675fecc9324",
+        "sha256": "84d3610070a2abbe9e86562b994d343822eefec828f24e5e88e636a63bddc15b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.3.1"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -2043,21 +2014,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "1e12aafe408aa50da80edfd679a2a6bf63ba7ab37c7fa98286da459a757b3399",
+        "sha256": "33b38b07d9ac7d16aff0426c61418752fd3e7a8c7dc8be786c875d6ce673b002",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.28"
+      "version": "2.5.4"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea",
+        "sha256": "4e396ac6f8751ab7d2d6e27f22f32c8350b07006028d534f5221503382f1fa69",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.7"
+      "version": "2.6.1"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -2103,11 +2074,11 @@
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
@@ -2190,11 +2161,11 @@
       "dependency": "direct main",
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
     "term_glyph": {
       "dependency": "transitive",
@@ -2220,11 +2191,11 @@
       "dependency": "direct main",
       "description": {
         "name": "tray_manager",
-        "sha256": "4be089ac5fbca1c1724ea2b28a4827ff84f217956558d4eaf9441fd231c160a0",
+        "sha256": "bc433331d714919a8d40b6575c084be78de56dbe2327c11ce995fca4ec51bbff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.0"
+      "version": "0.8.2"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -2350,11 +2321,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "9d0e3b9cb16542ad660daee871e726a10d13a93b7b5391677c3160e8f5e83935",
+        "sha256": "82885f6ac633044e7a4e4d8d745724a67aa0dc50af5d8a81ec29379f63c29035",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.3"
+      "version": "1.2.6"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2370,31 +2341,31 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "4dca4feb77dc3ec7f6e27e49c53241eb8217f55e4f9b12599a27f8903bca5682",
+        "sha256": "4c9d2e7121eea8b4f160e6e435900a0ae7214cfc97c2d6cf84c25532b789b50d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.0"
+      "version": "1.3.4"
     },
     "vector_math": {
       "dependency": "direct main",
       "description": {
         "name": "vector_math",
-        "sha256": "92b9910f66ed1057fd4da7b040ae7c74cafacf885bdc81be496928d5049b032d",
+        "sha256": "fa49e1674cb84acb900141714e6c6e1f9ae099827c24d141430ff6819db4e1bc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.3"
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
     "wakelock_plus": {
       "dependency": "direct main",
@@ -2430,11 +2401,11 @@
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
@@ -2467,6 +2438,26 @@
       "source": "git",
       "version": "1.2.2"
     },
+    "webview_all_linux": {
+      "dependency": "direct main",
+      "description": {
+        "name": "webview_all_linux",
+        "sha256": "323defb2cb47fb895128901fa28bfe90181a24b27dafec39549690489ca7b178",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.10"
+    },
+    "webview_platform_interface": {
+      "dependency": "direct main",
+      "description": {
+        "name": "webview_platform_interface",
+        "sha256": "942a83228679c16e8aabb9fff1e3dbc6fdf842517d0f566699f10a567b681b9a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.10"
+    },
     "win32": {
       "dependency": "direct main",
       "description": {
@@ -2490,13 +2481,12 @@
     "window_manager": {
       "dependency": "direct main",
       "description": {
-        "path": "packages/window_manager",
-        "ref": "main",
-        "resolved-ref": "ac535d09a5850279e6591a9bdd285f9a3edeebf8",
-        "url": "https://github.com/bggRGjQaUbCoE/window_manager.git"
+        "name": "window_manager",
+        "sha256": "bdd6b1a2c1ce50f3bba7ffbaa0d5dc5feb6b6a24fd20269da4de90244f77a471",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "0.5.2"
+      "source": "hosted",
+      "version": "0.6.0"
     },
     "windows_file_picker": {
       "dependency": "transitive",
@@ -2541,6 +2531,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0 <4.0.0",
-    "flutter": "3.47.7"
+    "flutter": "3.47.9"
   }
 }
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index d85c3499182b..821e29aa9f93 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "b2d6a5befb6dd292b9f7ad98794f3620f6dfb818",
-  "revCount": 5472,
-  "commitDate": 1791637291,
-  "hash": "sha256-PrXUQdEZUMNkTzaS7gGgQTrRWcF+4a0tFSpWqLwaubI="
+  "rev": "d9e9626f1a3f89cd9ca85e18f61aaba02634e12a",
+  "revCount": 5598,
+  "commitDate": 1793691286,
+  "hash": "sha256-UuJ3kmYqXGZ9HOii1oCvecm12SNwjrnpOzvhnETSihA="
 }
