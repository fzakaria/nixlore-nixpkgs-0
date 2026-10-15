From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: 0.9.7 -> 0.9.9
Date: Thu, 15 Oct 2026 19:52:34 +0000
Message-ID: <574578.patch.9c5d69c88acc@nixpkgs.nixlore.dev>
In-Reply-To: <574578@nixpkgs.nixlore.dev>
References: <574578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574578/commits/9c5d69c88acc15b63bfa17f7b1b5047897c048a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/git-hashes.json   |  20 +-
 pkgs/by-name/ma/mangayomi/package.nix       |   4 +-
 pkgs/by-name/ma/mangayomi/pubspec.lock.json | 264 +++++++++-----------
 3 files changed, 134 insertions(+), 154 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/git-hashes.json b/pkgs/by-name/ma/mangayomi/git-hashes.json
index fac1a5d0a497..7de0dbd05a14 100644
--- a/pkgs/by-name/ma/mangayomi/git-hashes.json
+++ b/pkgs/by-name/ma/mangayomi/git-hashes.json
@@ -3,17 +3,17 @@
   "device_info_plus": "sha256-90wC3u8ZzJ/vcsZ/aePCeZDUpHyZWes012qipP/Qc58=",
   "flutter_discord_rpc_fork": "sha256-xKCcyOenBMcdyYViZ7YKIaS2CcoAHgjRlrIBiNYIli0=",
   "flutter_inappwebview": "sha256-i71QqgP1xfwr7fFonIjMjcDQWiGcK6V/JpRGJdd7PBE=",
-  "flutter_qjs": "sha256-sEcc87UV2xaXagv70YJO1cq9DVuck+Gq+Ch2MrZl7Zs=",
+  "flutter_qjs": "sha256-3hiraXcZyjCH1HA2YUKItfyB17Eoe2mNpGlgKghIG4U=",
   "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
   "isar_community_generator": "sha256-4M5nmNvWGJK5CdK4oMrhFjOTdcGg5wo15zDruVEa97k=",
-  "m_extension_server": "sha256-TbnFcwtvZ/XvOcYCmDjIocUjKBktlwId7BB6nr3oT8c=",
-  "media_kit": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_android_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_ios_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_linux": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_macos_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_libs_windows_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
-  "media_kit_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "m_extension_server": "sha256-n4p1fxvgGL9X6Sw0fJauKaOaiUc6HHCxWNfOvTvaiVg=",
+  "media_kit": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_android_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_ios_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_linux": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_macos_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_libs_windows_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
+  "media_kit_video": "sha256-LdNrSRgMMdaqoSVJoUOj5eGF9DYc1T2+yA44A21VNLY=",
   "package_info_plus": "sha256-90wC3u8ZzJ/vcsZ/aePCeZDUpHyZWes012qipP/Qc58="
 }
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index b56e34d6adb6..39698c434e91 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.9.7";
+  version = "0.9.9";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-5ZjyG3NRati8IWGI2QpV0Ywu9sAI4vrFGRJorH5MbQk=";
+    hash = "sha256-J3YPn6Q8GM6Tc+OrYbJIR8u1H8vGLwrYiK0g0LZinnw=";
   };
 
   metaCommon = {
diff --git a/pkgs/by-name/ma/mangayomi/pubspec.lock.json b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
index c439a1180e12..09a46604a45d 100644
--- a/pkgs/by-name/ma/mangayomi/pubspec.lock.json
+++ b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
@@ -174,21 +174,21 @@
       "dependency": "transitive",
       "description": {
         "name": "build_config",
-        "sha256": "94eaf6708fe64408c632ef2689ca3777b112f9421306ccf4f8c84d7c5c9f83f8",
+        "sha256": "d466ed2dc9c6cd1d169948879b84ee061eb5e22c64a7c6089879c6296d272a8d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.2"
+      "version": "1.3.3"
     },
     "build_daemon": {
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "79e05eaf15a48d7230b053a4363b8eaac0cc234bbd0134c3229455481f55cbc6",
+        "sha256": "e1d40ef3f7934986d5da2271b1ba07794921ce263e44d622fb6c406d76589e33",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.5"
+      "version": "4.1.6"
     },
     "build_runner": {
       "dependency": "direct dev",
@@ -204,21 +204,21 @@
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
     "characters": {
       "dependency": "transitive",
@@ -264,31 +264,31 @@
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
       "dependency": "direct main",
       "description": {
         "name": "code_assets",
-        "sha256": "cfd4f5f575a49c5f10ca856e9846073f1e6c3ee94912377eea5f6cefc5272941",
+        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "code_builder": {
       "dependency": "transitive",
       "description": {
         "name": "code_builder",
-        "sha256": "6a6cab2ba4680d6423f34a9b972a4c9a94ebe1b62ecec4e1a1f2cba91fd1319d",
+        "sha256": "aa5932e94c6c39c2f9ec4e5e06dfdd11a9430a61f6c41b6ba75b28ce0c481baf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.11.1"
+      "version": "4.12.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -344,11 +344,11 @@
       "dependency": "transitive",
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
       "dependency": "direct main",
@@ -384,11 +384,11 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "e9dfe7fac704028f8928cbe4028a0be5e8a709498e8daf8247de99e99a32aef3",
+        "sha256": "c23816577a1280cff409e989541767887011f8f1d8c1863a794ed308af46f2a9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.2"
+      "version": "1.1.1"
     },
     "d4rt": {
       "dependency": "direct main",
@@ -831,7 +831,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "3261eb462c975d66dbd713c15f1959c6f976412e",
+        "resolved-ref": "b64d2e3a8b2bf3b32ab4c3acef34a11636d5b87f",
         "url": "https://github.com/kodjodevf/flutter_qjs.git"
       },
       "source": "git",
@@ -861,41 +861,41 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "d87713a152ee2f255117bdbbf43da1dea1797e0551e499e0334f0c9dcfafddd2",
+        "sha256": "d4e1fb6b2cb524868929e78dc0282fa000554b22060fb53789dc481c9fc95bb8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.1.1"
+      "version": "11.2.0"
     },
     "flutter_secure_storage_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_darwin",
-        "sha256": "ac6d76a752de0cd738334eb4b21743fc4943f449f5b6e308f18838b048c02ac0",
+        "sha256": "a031ceac9b070e62ef183cd7f7d1a8798ebde402d5049f0fe6eb3a51bd797a21",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.0"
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
-        "sha256": "4bc033841169d07f690d46d89dbc3f5305b6562820822445384c82e0866e2719",
+        "sha256": "64951127f001f546891c86f414972bf49ef2c4c8a4c92c65f5790cc0c9100045",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.1.1"
     },
     "flutter_secure_storage_web": {
       "dependency": "transitive",
@@ -1004,21 +1004,21 @@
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
-        "sha256": "008ab21d89d0de8ccd79586838f7533f126c2d894f50bf25f2947888d3c225b5",
+        "sha256": "530dcbb298dc7c319aea9e3b7c580a61effb2abee2c93825d2dd8d5af0e230f1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "18.0.1"
+      "version": "18.0.2"
     },
     "google_fonts": {
       "dependency": "direct main",
@@ -1060,26 +1060,6 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "hive": {
-      "dependency": "direct main",
-      "description": {
-        "name": "hive",
-        "sha256": "8dcf6db979d7933da8217edcec84e9df1bdb4e4edc7fc77dbd5aa74356d6d941",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.3"
-    },
-    "hive_flutter": {
-      "dependency": "direct main",
-      "description": {
-        "name": "hive_flutter",
-        "sha256": "dca1da446b1d808a51689fb5d0c6c9510c0a2ba01e22805d492c73b68e33eecc",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.0"
-    },
     "hooks": {
       "dependency": "direct main",
       "description": {
@@ -1194,11 +1174,11 @@
       "dependency": "transitive",
       "description": {
         "name": "io",
-        "sha256": "dfd5a80599cf0165756e3181807ed3e77daf6dd4137caaad72d0b7931597650b",
+        "sha256": "2635216ca6a737e60de577ffa1a48a0bec76ca8a62917cfc1bb88c14c570646f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.5"
+      "version": "1.1.0"
     },
     "isar_community": {
       "dependency": "direct main",
@@ -1255,21 +1235,21 @@
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "f038e58b4dc2c9037f50e233175086337e0b305e356d28211bf55f21c504cbd3",
+        "sha256": "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "1.1.0"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "7b717011ea40d04fd47c2731d3d1d36eb99eba3435c2753d62489e8c3c9991d5",
+        "sha256": "b2310cdd4c18c65c081ab141a41efa94aa26c65431803703ece51996f174f351",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.2"
+      "version": "1.0.3"
     },
     "jni_util": {
       "dependency": "transitive",
@@ -1385,21 +1365,21 @@
       "dependency": "transitive",
       "description": {
         "name": "local_auth_android",
-        "sha256": "fdb936d59ab945c7af297defd67bd1ed87b11b6db1bc16d01e94677a8f1c38ec",
+        "sha256": "76c389998fe95cff4352644776ab5775f24ddd58f179dbf3df1b9c268cbbadc4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.9"
+      "version": "2.2.0"
     },
     "local_auth_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "local_auth_darwin",
-        "sha256": "a8c3d4e17454111f7fd31ff72a31222359f6059f7fe956c2dcfe0f88f49826d4",
+        "sha256": "b1b2d938cc3511512e552d92e782e055b8dc29c83e21c59e6ecfc6bd79ab0744",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.3"
+      "version": "2.0.4"
     },
     "local_auth_platform_interface": {
       "dependency": "transitive",
@@ -1415,11 +1395,11 @@
       "dependency": "transitive",
       "description": {
         "name": "local_auth_windows",
-        "sha256": "be12c5b8ba5e64896983123655c5f67d2484ecfcc95e367952ad6e3bff94cb16",
+        "sha256": "d72b8a441e5e6a679902f87c51529fcce65f442d77598484cf35454c3d733eda",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "logging": {
       "dependency": "transitive",
@@ -1436,11 +1416,11 @@
       "description": {
         "path": ".",
         "ref": "HEAD",
-        "resolved-ref": "afb3908993f0a249e6e597fbb74f719c9bdd0fcf",
+        "resolved-ref": "664fd81aeed63d7d234d95baa907bd285ffa59bc",
         "url": "https://github.com/kodjodevf/m_extension_server.git"
       },
       "source": "git",
-      "version": "0.0.9"
+      "version": "0.1.1"
     },
     "marquee": {
       "dependency": "direct main",
@@ -1476,19 +1456,19 @@
       "dependency": "transitive",
       "description": {
         "name": "material_ui",
-        "sha256": "fbfb53cab6c4629438feeade5f3d305f72944bc9d9f25786b19106d32b80ec45",
+        "sha256": "32d98f11cf5942a095a8c3e01b03e4de3b17941437713dcf36b1088fb62e23d2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.5.0"
     },
     "media_kit": {
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
         "ref": "HEAD",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.2.2"
@@ -1497,9 +1477,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.3.8"
@@ -1508,9 +1488,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
@@ -1519,9 +1499,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.2.1"
@@ -1530,9 +1510,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
@@ -1542,8 +1522,8 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "HEAD",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.0.7"
@@ -1552,9 +1532,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "1.0.11"
@@ -1564,8 +1544,8 @@
       "description": {
         "path": "media_kit_video",
         "ref": "HEAD",
-        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
-        "url": "https://github.com/Schnitzel5/media-kit.git"
+        "resolved-ref": "0596bb4a94017a7c380f068a1cf6eb6ac7b3199a",
+        "url": "https://github.com/kodjodevf/media-kit.git"
       },
       "source": "git",
       "version": "2.0.0"
@@ -1584,11 +1564,11 @@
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
     "mockito": {
       "dependency": "transitive",
@@ -1604,11 +1584,11 @@
       "dependency": "direct main",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "9d233b6f2d9c52e1a2b5fbe70451d2c10ac674d3bb419d0ec8de14989d437c26",
+        "sha256": "90eaad8059ebc2004a63810a4696ea9acdb02473e47ed3b6b3bafb100ac77e31",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.19.4"
+      "version": "0.19.5"
     },
     "nm": {
       "dependency": "transitive",
@@ -1644,11 +1624,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "ad56fd53a78ff6b1472fa59ff2a4e8b8ccabafc586fc263a1dfad0b99b5553e3",
+        "sha256": "5c80c2ad6e2c0397de5db38c6d653e69616a3397e13aa7633bf39eb668f2041b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.0"
+      "version": "9.6.2"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1775,11 +1755,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "f49cb15a064ea9d974fc7fbb302099353b7b170d07284e86e264561579e5bcf8",
+        "sha256": "066bbbc60031b63b916a3871e7bb4b6a8c5e7cec8146dafec53d1da304eff0a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.1"
+      "version": "9.6.2"
     },
     "permission_handler_html": {
       "dependency": "transitive",
@@ -1795,11 +1775,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_platform_interface",
-        "sha256": "a5c8a97ecf5616112a5b16d4b8e9ec0e5ae90ef63ac69c0d7b8ae240be760b23",
+        "sha256": "ed86a61c190258fdd65de395ea0632822e3415c1faec38eae0c31b479c28a531",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.4.0"
+      "version": "4.4.1"
     },
     "permission_handler_windows": {
       "dependency": "transitive",
@@ -1815,11 +1795,11 @@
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
@@ -1835,11 +1815,11 @@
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
@@ -1865,11 +1845,11 @@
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
     "posix": {
       "dependency": "transitive",
@@ -1925,21 +1905,21 @@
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
+        "sha256": "c38b81cbf34450b67e0265d73433569d12e34782e30ed769c9cc99c9d5f2e796",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.6.0"
     },
     "quiver": {
       "dependency": "transitive",
@@ -2174,11 +2154,11 @@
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
@@ -2290,11 +2270,11 @@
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
     "state_notifier": {
       "dependency": "transitive",
@@ -2320,11 +2300,11 @@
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
@@ -2350,21 +2330,21 @@
       "dependency": "transitive",
       "description": {
         "name": "synchronized",
-        "sha256": "3a7b5d17422dd0f8d5c6c14feaa5a1c65638b9455f871a96f08437562c046931",
+        "sha256": "397b146f97613b83d84bdccb439bc8d0f3aebb6c1d14a9641e6f24201c490b2d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.1+2"
+      "version": "3.4.2"
     },
     "table_calendar": {
       "dependency": "direct main",
       "description": {
         "name": "table_calendar",
-        "sha256": "f276347cad425ef837a41e8d9ad43f3ee7d59227aa4c36d7430607a5a18fa3b3",
+        "sha256": "c46a7b6e853154bde099cc6b9d151268a721b16c24e6cacc5c9ee8dfe6a55243",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.1"
+      "version": "3.3.0"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2460,41 +2440,41 @@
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
@@ -2520,11 +2500,11 @@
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
@@ -2540,11 +2520,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "f36f9f3be64c6198714492bb455c11056e33e2f85d9a0b676a48301e44fdcf47",
+        "sha256": "92b9910f66ed1057fd4da7b040ae7c74cafacf885bdc81be496928d5049b032d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.3"
     },
     "vm_service": {
       "dependency": "transitive",
@@ -2560,31 +2540,31 @@
       "dependency": "transitive",
       "description": {
         "name": "volume_controller",
-        "sha256": "9e77687434a3f4095d8faf5321ed1c8014f78d5c555231543717c155f03b446f",
+        "sha256": "a77534cf64fab42c47b7fc7a9fdc85fb8566c9477790bd1de53e3ed7991f0c94",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.6.1"
+      "version": "3.7.1"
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
@@ -2700,11 +2680,11 @@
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
     "xpath_selector": {
       "dependency": "transitive",
@@ -2740,11 +2720,11 @@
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
     },
     "yaml_edit": {
       "dependency": "transitive",
@@ -2758,7 +2738,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.4 <4.0.0",
-    "flutter": ">=3.44.0"
+    "dart": ">=3.13.5 <4.0.0",
+    "flutter": ">=3.47.0"
   }
 }
