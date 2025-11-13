From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: 2.4.0 -> 2.4.1
Date: Thu, 13 Nov 2025 19:08:04 +0000
Message-ID: <461339.patch.bbb3f022420c@nixpkgs.nixlore.dev>
In-Reply-To: <461339@nixpkgs.nixlore.dev>
References: <461339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461339/commits/bbb3f022420c0b0f3495713648f74e53d7c15e1d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/git-hashes.json     |   8 +-
 pkgs/by-name/bu/butterfly/package.nix         |   4 +-
 pkgs/by-name/bu/butterfly/pubspec.lock.json   | 348 +++++++-----------
 .../dart/package-source-builders/default.nix  |   1 +
 .../pdfium_flutter/default.nix                |  25 ++
 .../package-source-builders/pdfrx/default.nix |  10 +-
 6 files changed, 173 insertions(+), 223 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/pdfium_flutter/default.nix

diff --git a/pkgs/by-name/bu/butterfly/git-hashes.json b/pkgs/by-name/bu/butterfly/git-hashes.json
index cf69dc3861d5..1f433e626cee 100644
--- a/pkgs/by-name/bu/butterfly/git-hashes.json
+++ b/pkgs/by-name/bu/butterfly/git-hashes.json
@@ -1,11 +1,13 @@
 {
   "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
-  "lw_file_system": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
+  "irondash_engine_context": "sha256-SaF2vZUEbamhLotu3XQhCGrDZDk9S/vQ8TGPkvJXVkw=",
+  "lw_file_system": "sha256-lvrS0CH0qbEqDthPMOZChRBmBGVvVAiOnz0iF8Db46g=",
   "lw_file_system_api": "sha256-ozp/mJq2o5pzQgFcTWLzG67XgHZRHoIRW+W0QDLCTFM=",
-  "lw_sysapi": "sha256-rs/nC6/uUGXHZ6kzb+RCcvtVP/zSYV9NdrUq+WHLOKQ=",
-  "material_leap": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
+  "lw_sysapi": "sha256-4Bqw04vepkC0DCGexWGFQdpdsnlG/0Sh1aZVDAugqcA=",
+  "material_leap": "sha256-mWNbQ6S9Ftn7i+SMPTZPXQP7XjjMkohn22aUoW5I4L4=",
   "networker": "sha256-YqCl/FODv8QZFnz1qVHoJLIioYhcluPiY4pP09MzvNE=",
   "networker_crypto": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
   "networker_socket": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
+  "super_native_extensions": "sha256-Bs83FAguu1qDnbSxXc5W2IMyAZ8pNUAh5wuu6amLKQ4=",
   "swamp_api": "sha256-74Zr2qUeS8JnWcqqU7zAwaD8ygnni76OuTOwQqobhCk="
 }
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index fe1de7e14284..2737541cf5e9 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -10,13 +10,13 @@
 }:
 
 let
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
     tag = "v${version}";
-    hash = "sha256-kxX9gHNKDlRir9TGSob6iz8cRJOqHdoYlvIi4MQAroc=";
+    hash = "sha256-izoxMMvNjcgBPpc0kvhv4OIuqa1OHvmeoqFKrVgp0bE=";
   };
 in
 flutter335.buildFlutterApplication {
diff --git a/pkgs/by-name/bu/butterfly/pubspec.lock.json b/pkgs/by-name/bu/butterfly/pubspec.lock.json
index ca98d6980ee1..9df3c0f8c40a 100644
--- a/pkgs/by-name/bu/butterfly/pubspec.lock.json
+++ b/pkgs/by-name/bu/butterfly/pubspec.lock.json
@@ -4,31 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "dd3d2ad434b9510001d089e8de7556d50c834481b9abc2891a0184a8493a19dc",
+        "sha256": "c209688d9f5a5f26b2fb47a188131a6fb9e876ae9e47af3737c0b4f58a93470d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "89.0.0"
+      "version": "91.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "c22b6e7726d1f9e5db58c7251606076a71ca0dbcf76116675edfadbec0c9e875",
+        "sha256": "f51c8499b35f9b26820cfe914828a6a98a94efd5cc78b37bb7d03debae3a1d08",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.0"
+      "version": "8.4.1"
     },
     "animations": {
       "dependency": "direct main",
       "description": {
         "name": "animations",
-        "sha256": "d3d6dcfb218225bbe68e87ccf6378bbb2e32a94900722c5f81611dad089911cb",
+        "sha256": "a8031b276f0a7986ac907195f10ca7cd04ecf2a8a566bd6dbe03018a9b02b427",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.11"
+      "version": "2.1.0"
     },
     "archive": {
       "dependency": "direct main",
@@ -70,25 +70,15 @@
       "source": "hosted",
       "version": "2.2.9"
     },
-    "bidi": {
-      "dependency": "transitive",
-      "description": {
-        "name": "bidi",
-        "sha256": "77f475165e94b261745cf1032c751e2032b8ed92ccb2bf5716036db79320637d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.13"
-    },
     "bloc": {
       "dependency": "transitive",
       "description": {
         "name": "bloc",
-        "sha256": "52c10575f4445c61dd9e0cafcc6356fdd827c4c64dd7945ef3c4105f6b6ac189",
+        "sha256": "a2cebb899f91d36eeeaa55c7b20b5915db5a9df1b8fd4a3c9c825e22e474537d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.0.0"
+      "version": "9.1.0"
     },
     "bloc_concurrency": {
       "dependency": "direct main",
@@ -114,11 +104,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "5b887c55a0f734b433b3b2d89f9cd1f99eb636b17e268a5b4259258bc916504b",
+        "sha256": "dfb67ccc9a78c642193e0c2d94cb9e48c2c818b3178a86097d644acdcde6a8d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "4.0.2"
     },
     "build_config": {
       "dependency": "transitive",
@@ -134,21 +124,21 @@
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "8e928697a82be082206edb0b9c99c5a4ad6bc31c9e9b8b2f291ae65cd4a25daa",
+        "sha256": "bf05f6e12cfea92d3c09308d7bcdab1906cd8a179b023269eed00c071004b957",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.4"
+      "version": "4.1.1"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "804c47c936df75e1911c19a4fb8c46fa8ff2b3099b9f2b2aa4726af3774f734b",
+        "sha256": "04f69b1502f66e22ae7990bbd01eb552b7f12793c4d3ea6e715d0ac5e98bcdac",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.8.0"
+      "version": "2.10.2"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -177,47 +167,47 @@
         "relative": true
       },
       "source": "path",
-      "version": "2.4.0"
+      "version": "2.4.1"
     },
     "camera": {
       "dependency": "direct main",
       "description": {
         "name": "camera",
-        "sha256": "d6ec2cbdbe2fa8f5e0d07d8c06368fe4effa985a4a5ddade9cc58a8cd849557d",
+        "sha256": "eefad89f262a873f38d21e5eec853461737ea074d7c9ede39f3ceb135d201cab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.2"
+      "version": "0.11.3"
     },
     "camera_android_camerax": {
       "dependency": "transitive",
       "description": {
         "name": "camera_android_camerax",
-        "sha256": "0db8e7b161ec6cdb2219540eaa4cf599dc963929e5f8ded3b20b3acb52712fa4",
+        "sha256": "d5256612833f9169c1698599a87370490622a188c5a7fb601169bb7b2f41f22b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.21+1"
+      "version": "0.6.24+1"
     },
     "camera_avfoundation": {
       "dependency": "transitive",
       "description": {
         "name": "camera_avfoundation",
-        "sha256": "a5a90297520e3b9841331161a7511626681153849c690c138e04a2b6d0af3026",
+        "sha256": "34bcd5db30e52414f1f0783c5e3f566909fab14141a21b3b576c78bd35382bf6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.21+3"
+      "version": "0.9.22+4"
     },
     "camera_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "camera_platform_interface",
-        "sha256": "ea1ef6ba79cdbed93df2d3eeef11542a90dec24dbcd9cde574926b86d7a09a10",
+        "sha256": "98cfc9357e04bad617671b4c1f78a597f25f08003089dd94050709ae54effc63",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.11.0"
+      "version": "2.12.0"
     },
     "camera_web": {
       "dependency": "transitive",
@@ -343,21 +333,21 @@
       "dependency": "direct main",
       "description": {
         "name": "cross_file",
-        "sha256": "7caf6a750a0c04effbb52a676dce9a4a592e10ad35c34d6d2d0e4811160d5670",
+        "sha256": "942a4791cd385a68ccb3b32c71c427aba508a1bb949b86dff2adbe4049f16239",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.4+2"
+      "version": "0.3.5"
     },
     "crypto": {
       "dependency": "transitive",
       "description": {
         "name": "crypto",
-        "sha256": "1e445881f28f22d6140f181e07737b22f1e099a5e1ff94b0af2f9e4a463f4855",
+        "sha256": "c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.6"
+      "version": "3.0.7"
     },
     "cryptography_flutter_plus": {
       "dependency": "direct main",
@@ -400,6 +390,16 @@
       "source": "hosted",
       "version": "4.6.1"
     },
+    "dart_pubspec_licenses": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_pubspec_licenses",
+        "sha256": "fafb90d50c182dd3d4f441c6aea75baff1e5311aab2f6430d3f40f6e3a1f5885",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.12"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
@@ -424,11 +424,11 @@
       "dependency": "transitive",
       "description": {
         "name": "device_info_plus",
-        "sha256": "98f28b42168cc509abc92f88518882fd58061ea372d7999aecc424345c7bff6a",
+        "sha256": "dd0e8e02186b2196c7848c9d394a5fd6e5b57a43a546082c5820b1ec72317e33",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.5.0"
+      "version": "12.2.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -490,85 +490,15 @@
       "source": "hosted",
       "version": "7.0.1"
     },
-    "file_selector": {
+    "file_picker": {
       "dependency": "direct main",
       "description": {
-        "name": "file_selector",
-        "sha256": "5f1d15a7f17115038f433d1b0ea57513cc9e29a9d5338d166cb0bef3fa90a7a0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.4"
-    },
-    "file_selector_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_android",
-        "sha256": "4be8ae7374c81daf88e49084a1d68dfe68466ef38a6a3d711cc0b83d53e22465",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.1+16"
-    },
-    "file_selector_ios": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_ios",
-        "sha256": "fe9f52123af16bba4ad65bd7e03defbbb4b172a38a8e6aaa2a869a0c56a5f5fb",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.3+2"
-    },
-    "file_selector_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_linux",
-        "sha256": "54cbbd957e1156d29548c7d9b9ec0c0ebb6de0a90452198683a7d23aed617a33",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.9.3+2"
-    },
-    "file_selector_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_macos",
-        "sha256": "19124ff4a3d8864fdc62072b6a2ef6c222d55a3404fe14893a3c02744907b60c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.9.4+4"
-    },
-    "file_selector_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_platform_interface",
-        "sha256": "a3994c26f10378a039faa11de174d7b78eb8f79e4dd0af2a451410c1a5c3f66b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.6.2"
-    },
-    "file_selector_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_web",
-        "sha256": "c4c0ea4224d97a60a7067eca0c8fd419e708ff830e0c83b11a48faf566cec3e7",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.9.4+2"
-    },
-    "file_selector_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "file_selector_windows",
-        "sha256": "320fcfb6f33caa90f0b58380489fc5ac05d99ee94b61aa96ec2bff0ba81d3c2b",
+        "name": "file_picker",
+        "sha256": "f8f4ea435f791ab1f817b4e338ed958cb3d04ba43d6736ffc39958d950754967",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3+4"
+      "version": "10.3.6"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -584,21 +514,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flex_color_scheme",
-        "sha256": "034d5720747e6af39b2ad090d82dd92d33fde68e7964f1814b714c9d49ddbd64",
+        "sha256": "6e713c27a2ebe63393a44d4bf9cdd2ac81e112724a4c69905fc41cbf231af11d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.0"
+      "version": "8.3.1"
     },
     "flex_seed_scheme": {
       "dependency": "transitive",
       "description": {
         "name": "flex_seed_scheme",
-        "sha256": "b06d8b367b84cbf7ca5c5603c858fa5edae88486c4e4da79ac1044d73b6c62ec",
+        "sha256": "828291a5a4d4283590541519d8b57821946660ac61d2e07d955f81cfcab22e5d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.5.1"
+      "version": "3.6.1"
     },
     "flutter": {
       "dependency": "direct main",
@@ -662,11 +592,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "b0694b7fb1689b0e6cc193b3f1fcac6423c4f93c74fb20b806c6b6f196db0c31",
+        "sha256": "306f0596590e077338312f38837f595c04f28d6cdeeac392d3d74df2f0003687",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.30"
+      "version": "2.0.32"
     },
     "flutter_secure_storage": {
       "dependency": "direct main",
@@ -732,11 +662,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "b9c2ad5872518a27507ab432d1fb97e8813b05f0fc693f9d40fad06d073e0678",
+        "sha256": "055de8921be7b8e8b98a233c7a5ef84b3a6fcc32f46f1ebf5b9bb3576d108355",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.1"
+      "version": "2.2.2"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -770,16 +700,6 @@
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
     "fuchsia_remote_debug_protocol": {
       "dependency": "transitive",
       "description": "flutter",
@@ -790,11 +710,11 @@
       "dependency": "transitive",
       "description": {
         "name": "get_it",
-        "sha256": "a4292e7cf67193f8e7c1258203104eb2a51ec8b3a04baa14695f4064c144297b",
+        "sha256": "ae78de7c3f2304b8d81f2bb6e320833e5e81de942188542328f074978cc0efa9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.0"
+      "version": "8.3.0"
     },
     "glob": {
       "dependency": "transitive",
@@ -810,11 +730,11 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "b1488741c9ce37b72e026377c69a59c47378493156fc38efb5a54f6def3f92a3",
+        "sha256": "c92d18e1fe994cb06d48aa786c46b142a5633067e8297cff6b5a3ac742620104",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "16.2.2"
+      "version": "17.0.0"
     },
     "graphs": {
       "dependency": "transitive",
@@ -830,11 +750,11 @@
       "dependency": "direct main",
       "description": {
         "name": "http",
-        "sha256": "bb2ce4590bc2667c96f318d68cac1b5a7987ec819351d32b1c987239a815e007",
+        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.6.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -860,11 +780,11 @@
       "dependency": "direct main",
       "description": {
         "name": "idb_shim",
-        "sha256": "ee391deb010143823d25db15f8b002945e19dcb5f2dd5b696a98cb6db7644012",
+        "sha256": "071f3b05032fa62e60ca15db9939f8afbaf403b37e67747ac88f858c3e999228",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.7"
+      "version": "2.6.7+1"
     },
     "image": {
       "dependency": "direct main",
@@ -903,13 +823,14 @@
       "version": "1.0.5"
     },
     "irondash_engine_context": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "irondash_engine_context",
-        "sha256": "2bb0bc13dfda9f5aaef8dde06ecc5feb1379f5bb387d59716d799554f3f305d7",
-        "url": "https://pub.dev"
+        "path": "engine_context/dart",
+        "ref": "06272db8cf132d89f9e93ce71a5af75251a98e16",
+        "resolved-ref": "06272db8cf132d89f9e93ce71a5af75251a98e16",
+        "url": "https://github.com/CodeDoctorDE/irondash"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.5.5"
     },
     "irondash_message_channel": {
@@ -1006,8 +927,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_file_system",
-        "ref": "12843672e8f33e9370444b13fca8134f4543f7ee",
-        "resolved-ref": "12843672e8f33e9370444b13fca8134f4543f7ee",
+        "ref": "7a5ca7e97f9bc92a4f3e886242ac07afb5980742",
+        "resolved-ref": "7a5ca7e97f9bc92a4f3e886242ac07afb5980742",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1028,8 +949,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_sysapi",
-        "ref": "7a9ebaba930ca39b6d2a4a76ab5056d7fad18a01",
-        "resolved-ref": "7a9ebaba930ca39b6d2a4a76ab5056d7fad18a01",
+        "ref": "38fd0a6df52bf4115a6926271734d36e601af9cf",
+        "resolved-ref": "38fd0a6df52bf4115a6926271734d36e601af9cf",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1069,8 +990,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/material_leap",
-        "ref": "12843672e8f33e9370444b13fca8134f4543f7ee",
-        "resolved-ref": "12843672e8f33e9370444b13fca8134f4543f7ee",
+        "ref": "d5e4559d7ebde73fd35ee8dded0ae70289535334",
+        "resolved-ref": "d5e4559d7ebde73fd35ee8dded0ae70289535334",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1253,21 +1174,21 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "993381400e94d18469750e5b9dcb8206f15bc09f9da86b9e44a9b0092a0066db",
+        "sha256": "e122c5ea805bb6773bb12ce667611265980940145be920cd09a4b0ec0285cb16",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.18"
+      "version": "2.2.20"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
-        "sha256": "16eef174aacb07e09c351502740fa6254c165757638eba1e9116b0a781201bbd",
+        "sha256": "efaec349ddfc181528345c56f8eda9d6cccd71c177511b132c6a0ddaefaa2738",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.3"
     },
     "path_provider_linux": {
       "dependency": "transitive",
@@ -1299,25 +1220,45 @@
       "source": "hosted",
       "version": "2.3.0"
     },
-    "pdf": {
+    "pdfium_dart": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pdfium_dart",
+        "sha256": "bf44cf85da2e828d9b59742315468484293d4b0ae5bbe253686ae507dcb53403",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.2"
+    },
+    "pdfium_flutter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pdfium_flutter",
+        "sha256": "c8864ad4eb37362d6d00183278df6e2d84aaab47afd986f181c3776f546c993b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.6"
+    },
+    "pdfrx": {
       "dependency": "direct main",
       "description": {
-        "name": "pdf",
-        "sha256": "28eacad99bffcce2e05bba24e50153890ad0255294f4dd78a17075a2ba5c8416",
+        "name": "pdfrx",
+        "sha256": "45d535ab7156144e19748e95ecbc1e2ef3f72ed0ea91fb2b22b7493dd95167a2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.11.3"
+      "version": "2.2.11"
     },
-    "pdf_widget_wrapper": {
+    "pdfrx_engine": {
       "dependency": "transitive",
       "description": {
-        "name": "pdf_widget_wrapper",
-        "sha256": "c930860d987213a3d58c7ec3b7ecf8085c3897f773e8dc23da9cae60a5d6d0f5",
+        "name": "pdfrx_engine",
+        "sha256": "46f9b2da314cb4b8fd3d5eace24977b91da0920110fea6f531892c10847dc256",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4"
+      "version": "0.3.3"
     },
     "perfect_freehand": {
       "dependency": "direct main",
@@ -1393,11 +1334,11 @@
       "dependency": "direct main",
       "description": {
         "name": "popover",
-        "sha256": "0606f3e10f92fc0459f5c52fd917738c29e7552323b28694d50c2d3312d0e1a2",
+        "sha256": "2b2e1c40658b05089ac9365211983ebdad067d34b9d8fa0313434b38f7efff07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.1"
+      "version": "0.4.0"
     },
     "posix": {
       "dependency": "transitive",
@@ -1409,16 +1350,6 @@
       "source": "hosted",
       "version": "6.0.3"
     },
-    "printing": {
-      "dependency": "direct main",
-      "description": {
-        "name": "printing",
-        "sha256": "482cd5a5196008f984bb43ed0e47cbfdca7373490b62f3b27b3299275bf22a93",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "5.14.2"
-    },
     "process": {
       "dependency": "transitive",
       "description": {
@@ -1553,21 +1484,21 @@
       "dependency": "transitive",
       "description": {
         "name": "sembast",
-        "sha256": "7119cf6f79bd1d48c8ec7943f4facd96c15ab26823021ed0792a487c7cd34441",
+        "sha256": "c8063c3146c3c8d5f5b04230de7682c768440a575fbda2634f14d22f263197c3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.8.5+1"
+      "version": "3.8.5+2"
     },
     "share_plus": {
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "3424e9d5c22fd7f7590254ba09465febd6f8827c8b19a44350de4ac31d92d3a6",
+        "sha256": "14c8860d4de93d3a7e53af51bff479598c4e999605290756bbbe45cf65b37840",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.0.0"
+      "version": "12.0.1"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
@@ -1593,21 +1524,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "a2608114b1ffdcbc9c120eb71a0e207c71da56202852d4aab8a5e30a82269e74",
+        "sha256": "34266009473bf71d748912da4bf62d439185226c03e01e2d9687bc65bbfcb713",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.12"
+      "version": "2.4.15"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "6a52cfcdaeac77cad8c97b539ff688ccfc458c007b4db12be584fbe5c0e49e03",
+        "sha256": "1c33a907142607c40a7542768ec9badfd16293bac51da3a4482623d15845f88b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.5.5"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1679,11 +1610,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "ccf30b0c9fbcd79d8b6f5bfac23199fb354938436f62475e14aea0f29ee0f800",
+        "sha256": "9098ab86015c4f1d8af6486b547b11100e73b193e1899015033cb3e14ad20243",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.1"
+      "version": "4.0.2"
     },
     "source_helper": {
       "dependency": "transitive",
@@ -1705,16 +1636,6 @@
       "source": "hosted",
       "version": "1.10.1"
     },
-    "sprintf": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sprintf",
-        "sha256": "1fc9ffe69d4df602376b52949af107d8f5703b77cda567c4d7d86a0693120f23",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.0.0"
-    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
@@ -1766,13 +1687,14 @@
       "version": "0.9.1"
     },
     "super_native_extensions": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "super_native_extensions",
-        "sha256": "b9611dcb68f1047d6f3ef11af25e4e68a21b1a705bbcc3eb8cb4e9f5c3148569",
-        "url": "https://pub.dev"
+        "path": "super_native_extensions",
+        "ref": "1055873bac1dcfa859d306b825eecf23b7587d23",
+        "resolved-ref": "1055873bac1dcfa859d306b825eecf23b7587d23",
+        "url": "https://github.com/CodeDoctorDE/super_native_extensions"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.9.1"
     },
     "swamp_api": {
@@ -1797,7 +1719,7 @@
       "version": "0.3.1"
     },
     "synchronized": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "synchronized",
         "sha256": "c254ade258ec8282947a0acbbc90b9575b4f19673533ee46f2f6e9b3aeefd7c0",
@@ -1870,21 +1792,21 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "199bc33e746088546a39cc5f36bac5a278c5e53b40cb3196f99e7345fdcfae6b",
+        "sha256": "5c8b6c2d89a78f5a1cca70a73d9d5f86c701b36b42f9c9dac7bad592113c28e9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.22"
+      "version": "6.3.24"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "d80b3f567a617cb923546034cc94bfe44eb15f989fe670b37f26abdb9d939cb7",
+        "sha256": "6b63f1441e4f653ae799166a72b50b1767321ecc263a57aadf825a7a2a5477d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.4"
+      "version": "6.3.5"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
@@ -1900,11 +1822,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "c043a77d6600ac9c38300567f33ef12b0ef4f4783a2c1f00231d2b1941fea13f",
+        "sha256": "8262208506252a3ed4ff5c0dc1e973d2c0e0ef337d0a074d35634da5d44397c9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.3"
+      "version": "3.2.4"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -1940,11 +1862,11 @@
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "a5be9ef6618a7ac1e964353ef476418026db906c4facdedaa299b7a2e71690ff",
+        "sha256": "a11b666489b1954e01d992f3d601b1804a33937b5a8fe677bd26b8a9f96f96e8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.1"
+      "version": "4.5.2"
     },
     "vector_graphics": {
       "dependency": "transitive",
@@ -2000,11 +1922,11 @@
       "dependency": "transitive",
       "description": {
         "name": "watcher",
-        "sha256": "5bf046f41320ac97a469d506261797f35254fa61c641741ef32dacda98b7d39c",
+        "sha256": "592ab6e2892f67760543fb712ff0177f4ec76c031f02f5b4ff8d3fc5eb9fb61a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.3"
+      "version": "1.1.4"
     },
     "web": {
       "dependency": "direct main",
@@ -2050,11 +1972,11 @@
       "dependency": "transitive",
       "description": {
         "name": "win32",
-        "sha256": "66814138c3562338d05613a6e368ed8cfb237ad6d64a9e9334be3f309acfca03",
+        "sha256": "d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.14.0"
+      "version": "5.15.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -2109,6 +2031,6 @@
   },
   "sdks": {
     "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.35.4"
+    "flutter": ">=3.35.7"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 2f9d42b27b75..1e7ba16b09a2 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -11,6 +11,7 @@
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
+  pdfium_flutter = callPackage ./pdfium_flutter { };
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
   rhttp = callPackage ./rhttp { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/pdfium_flutter/default.nix b/pkgs/development/compilers/dart/package-source-builders/pdfium_flutter/default.nix
new file mode 100644
index 000000000000..76a43f24c9a9
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/pdfium_flutter/default.nix
@@ -0,0 +1,25 @@
+{
+  stdenv,
+  pdfium-binaries,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "pdfium_flutter";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    substituteInPlace linux/CMakeLists.txt \
+      --replace-fail "\''${PDFIUM_DIR}/\''${PDFIUM_RELEASE}" "${pdfium-binaries}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp --recursive . $out
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix b/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
index bf8d5b92a7d1..9de8f332afdd 100644
--- a/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
@@ -1,25 +1,25 @@
 {
+  lib,
   stdenv,
   pdfium-binaries,
 }:
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pdfrx";
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder version "2.2.9") ''
     substituteInPlace linux/CMakeLists.txt \
-        --replace-fail "\''${PDFIUM_DIR}/\''${PDFIUM_RELEASE}" "${pdfium-binaries}"
+      --replace-fail "\''${PDFIUM_DIR}/\''${PDFIUM_RELEASE}" "${pdfium-binaries}"
   '';
 
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -a ./* $out/
+    cp --recursive . $out
 
     runHook postInstall
   '';
