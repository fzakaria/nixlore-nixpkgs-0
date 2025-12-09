From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wox: 2.0.0-beta.5 -> 2.0.0-beta.6
Date: Tue, 09 Dec 2025 22:35:44 +0000
Message-ID: <469431.patch.0f2d1eec0112@nixpkgs.nixlore.dev>
In-Reply-To: <469431@nixpkgs.nixlore.dev>
References: <469431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469431/commits/0f2d1eec011268e714bcc287ed457f0c08a6e01c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wox/package.nix       |   9 +-
 pkgs/by-name/wo/wox/pubspec.lock.json | 160 +++++++++++---------------
 2 files changed, 72 insertions(+), 97 deletions(-)

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index eabf3ece703f..2c794d504d4c 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -22,13 +22,13 @@
 }:
 
 let
-  version = "2.0.0-beta.5";
+  version = "2.0.0-beta.6";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${version}";
-    hash = "sha256-ZuKsIWooLqGeEex8uRiMVYVxnAJyiQt0soZ9OP6+qq0=";
+    hash = "sha256-IZuk2ZADagJJuwS6X+gSAE0hjZQpvz8o0xR7TJWnCNY=";
   };
 
   metaCommon = {
@@ -75,7 +75,7 @@ let
         sourceRoot
         ;
       fetcherVersion = 2;
-      hash = "sha256-HhdMwVNt7178EQlZGpTiTySBp8GR9tBpUaikEWt1BGY=";
+      hash = "sha256-OyXYuUCvT9I5xusouoBG9CX4Efl+aTZAYSkOBVDzQVs=";
     };
 
     buildPhase = ''
@@ -152,9 +152,10 @@ buildGoModule {
       --replace-fail "update-desktop-database" "${desktop-file-utils}/bin/update-desktop-database" \
       --replace-fail "xdg-mime" "${xdg-utils}/bin/xdg-mime" \
       --replace-fail "Exec=%s" "Exec=wox"
+    sed -i '/^	"path"$/d' plugin/host/host_python.go
   '';
 
-  vendorHash = "sha256-Ft4X2woSf0ib0Z8dAwf0VAFQv0ck9nVs7EnpWgGi2+0=";
+  vendorHash = "sha256-P62Q9oRRodo71n/9jzJqlsDvPkia2SQsRq28AhJ1Wno=";
 
   proxyVendor = true;
 
diff --git a/pkgs/by-name/wo/wox/pubspec.lock.json b/pkgs/by-name/wo/wox/pubspec.lock.json
index 43e007359e10..9d977984fe1b 100644
--- a/pkgs/by-name/wo/wox/pubspec.lock.json
+++ b/pkgs/by-name/wo/wox/pubspec.lock.json
@@ -154,21 +154,21 @@
       "dependency": "transitive",
       "description": {
         "name": "device_info_plus_platform_interface",
-        "sha256": "0b04e02b30791224b31969eb1b50d723498f402971bff3630bca2ba839bd1ed2",
+        "sha256": "e1ea89119e34903dca74b883d0dd78eb762814f97fb6c76f35e9ff74d261a18f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.2"
+      "version": "7.0.3"
     },
     "dio": {
       "dependency": "direct main",
       "description": {
         "name": "dio",
-        "sha256": "253a18bbd4851fecba42f7343a1df3a9a4c1d31a2c1b37e221086b4fa8c8dbc9",
+        "sha256": "d90ee57923d1828ac14e492ca49440f65477f4bb1263575900be731a3dac66a9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.8.0+1"
+      "version": "5.9.0"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
@@ -270,16 +270,6 @@
       "source": "hosted",
       "version": "1.1.1"
     },
-    "fluent_ui": {
-      "dependency": "direct main",
-      "description": {
-        "name": "fluent_ui",
-        "sha256": "76c4ba700bb26ac9894b9c6b16cae40f36f78266b2281c995d814b01a7c75356",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.11.5"
-    },
     "flutter": {
       "dependency": "direct main",
       "description": "flutter",
@@ -300,11 +290,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_code_editor",
-        "sha256": "18cc1200e7481fcf144bc970fdec4e75b83e3f523da60bbf55810a4e8dd6f5fb",
+        "sha256": "52da5d30f14b58ebd49a7ffa9f281430899b8bd02c12bf63a68756206470d99e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.3"
+      "version": "0.3.4"
     },
     "flutter_highlight": {
       "dependency": "direct main",
@@ -336,31 +326,25 @@
       "source": "hosted",
       "version": "4.0.0"
     },
-    "flutter_localizations": {
-      "dependency": "transitive",
-      "description": "flutter",
-      "source": "sdk",
-      "version": "0.0.0"
-    },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "f948e346c12f8d5480d2825e03de228d0eb8c3a737e4cdaa122267b89c022b5e",
+        "sha256": "b0694b7fb1689b0e6cc193b3f1fcac6423c4f93c74fb20b806c6b6f196db0c31",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.28"
+      "version": "2.0.30"
     },
     "flutter_svg": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "d44bf546b13025ec7353091516f6881f1d4c633993cb109c3916c3a0159dadf1",
+        "sha256": "b9c2ad5872518a27507ab432d1fb97e8813b05f0fc693f9d40fad06d073e0678",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.1"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -478,11 +462,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "2c11f3f94c687ee9bad77c171151672986360b2b001d109814ee7140b2cf261b",
+        "sha256": "bb2ce4590bc2667c96f318d68cac1b5a7987ec819351d32b1c987239a815e007",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.5.0"
     },
     "http_parser": {
       "dependency": "transitive",
@@ -518,11 +502,11 @@
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "8dcda04c3fc16c14f48a7bb586d4be1f0d1572731b6d81d51772ef47c02081e0",
+        "sha256": "33e2e26bdd85a0112ec15400c8cbffea70d0f9c3407491f672a2fad47915e2de",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.1"
+      "version": "11.0.2"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
@@ -568,11 +552,11 @@
       "dependency": "direct main",
       "description": {
         "name": "logger",
-        "sha256": "be4b23575aac7ebf01f225a241eb7f6b5641eeaf43c6a8613510fc2f8cf187d1",
+        "sha256": "55d6c23a6c15db14920e037fe7e0dc32e7cdaf3b64b4b25df2d541b5b6b81c0c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.0"
+      "version": "2.6.1"
     },
     "lottie": {
       "dependency": "direct main",
@@ -598,11 +582,11 @@
       "dependency": "transitive",
       "description": {
         "name": "macos_window_utils",
-        "sha256": "997d84f148c0e5a2bdb93997425a4289432984b135646c3f6134c697ef82ce3e",
+        "sha256": "d4df3501fd32ac0d2d7590cb6a8e4758337d061c8fa0db816fdd636be63a8438",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.0"
+      "version": "1.9.0"
     },
     "markdown": {
       "dependency": "transitive",
@@ -645,7 +629,7 @@
       "version": "0.11.1"
     },
     "math_expressions": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "math_expressions",
         "sha256": "218dc65bed4726562bb31c53d8daa3cc824664b26fb72d77bc592757edf74ba0",
@@ -664,6 +648,16 @@
       "source": "hosted",
       "version": "1.16.0"
     },
+    "mime": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mime",
+        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
     "mocktail": {
       "dependency": "transitive",
       "description": {
@@ -708,21 +702,21 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "d0d310befe2c8ab9e7f393288ccbb11b60c019c6b5afc21973eeee4dda2b35e9",
+        "sha256": "993381400e94d18469750e5b9dcb8206f15bc09f9da86b9e44a9b0092a0066db",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.17"
+      "version": "2.2.18"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
-        "sha256": "4843174df4d288f5e29185bd6e72a6fbdf5a4a4602717eed565497429f179942",
+        "sha256": "16eef174aacb07e09c351502740fa6254c165757638eba1e9116b0a781201bbd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.4.2"
     },
     "path_provider_linux": {
       "dependency": "transitive",
@@ -788,11 +782,11 @@
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "f0d7856b6ca1887cfa6d1d394056a296ae33489db914e365e2044fdada449e62",
+        "sha256": "6323a5b0fa688b6a010df4905a56b00181479e6d10534cecfecede2aa55add61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.2"
+      "version": "6.0.3"
     },
     "protocol_handler": {
       "dependency": "direct main",
@@ -854,26 +848,6 @@
       "source": "hosted",
       "version": "0.2.0"
     },
-    "recase": {
-      "dependency": "transitive",
-      "description": {
-        "name": "recase",
-        "sha256": "e4eb4ec2dcdee52dcf99cb4ceabaffc631d7424ee55e56f280bc039737f89213",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.1.0"
-    },
-    "scroll_pos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "scroll_pos",
-        "sha256": "cebf602b2dd939de6832bb902ffefb574608d1b84f420b82b381a4007d3c1e1b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.0"
-    },
     "scroll_to_index": {
       "dependency": "transitive",
       "description": {
@@ -954,81 +928,81 @@
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_core",
-        "sha256": "69fa2cccda6013770273fb726d03528c35d6ced00a28a7b21fae8c7d5c756a73",
+        "sha256": "bee87cdfe527b31705190162e3bd27bf468d591ae7c68182244bdfd94e21f737",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_flutter_pdf": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_pdf",
-        "sha256": "d6035c31119ae608aa12f367bff60f5b7a84e573daebff1dee26a064c7e56384",
+        "sha256": "08fc998934dab953e980ab3b98482e994beda2e736b88c9fec99cdcf04036509",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_flutter_pdfviewer": {
       "dependency": "direct main",
       "description": {
         "name": "syncfusion_flutter_pdfviewer",
-        "sha256": "d4702be3e6d1b4ebed85924eb1ea4fd4fc7e22127aecf5bac697416e85ae1f0a",
+        "sha256": "240c3c50e5a9a0ed2ca9d0449414f83ddcb09dafc798362bf8d8db11dabffdfe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_flutter_signaturepad": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_signaturepad",
-        "sha256": "b7f56757d2eb3d97d9f1d97afbb0b486a21f8c4e7e264bb182bd7904cae2e4b0",
+        "sha256": "903dcd8a6afcd94488be296f9e45c28e2ea6634849eccb70066e310db4198edc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_pdfviewer_macos": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_macos",
-        "sha256": "3a063fbdc5770e3a4ea1be3fa4e0aea94521fc2119a661999640fced899633e6",
+        "sha256": "529befb03610bc5f647ddba84150355bea18a25f5ce8329f3065971a498b89d1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_pdfviewer_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_platform_interface",
-        "sha256": "ac9322a84b399bb551e9876d47cea766ddb4677e34e9a4edc6b6d7cfffc056d4",
+        "sha256": "e27a16b987b7b0d241a153ac96119c2bf753075cae93301e0143ebf7c139503b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_pdfviewer_web": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_web",
-        "sha256": "ff3d9c65a5ffa15b0930c5ebbe80a097d36532ea8729c41204ba18dea50b5781",
+        "sha256": "1cf1d8f8871fd421e454e7e38f1044b6b170bb0201a5bee8634210d27aa79e2e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "syncfusion_pdfviewer_windows": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_windows",
-        "sha256": "bc5d6667cc249a4788d154d06539ea151089fc80ca893a0aa031723f97271042",
+        "sha256": "cc6826cdae73657d010bd4480b5c6f06a78589e86185eeec9f6ec931c4c4276a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.5"
+      "version": "29.2.11"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1084,31 +1058,31 @@
       "dependency": "direct main",
       "description": {
         "name": "url_launcher",
-        "sha256": "9d06212b1362abc2f0f0d78e6f09f726608c74e3b9462e8368bb03314aa8d603",
+        "sha256": "f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.1"
+      "version": "6.3.2"
     },
     "url_launcher_android": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "8582d7f6fe14d2652b4c45c9b6c14c0b678c2af2d083a11b604caeba51930d79",
+        "sha256": "81777b08c498a292d93ff2feead633174c386291e35612f8da438d6e92c4447e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.16"
+      "version": "6.3.20"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "7f2022359d4c099eea7df3fdf739f7d3d3b9faf3166fb1dd390775176e0b76cb",
+        "sha256": "d80b3f567a617cb923546034cc94bfe44eb15f989fe670b37f26abdb9d939cb7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.3"
+      "version": "6.3.4"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
@@ -1124,11 +1098,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "17ba2000b847f334f16626a574c702b196723af2a289e7a93ffcb79acff855c2",
+        "sha256": "c043a77d6600ac9c38300567f33ef12b0ef4f4783a2c1f00231d2b1941fea13f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "3.2.3"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -1174,11 +1148,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "44cc7104ff32563122a929e4620cf3efd584194eec6d1d913eb5ba593dbcf6de",
+        "sha256": "a4f059dc26fc8295b5921376600a194c4ec7d55e72f2fe4c7d2831e103d461e6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.18"
+      "version": "1.1.19"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -1194,11 +1168,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "1b4b9e706a10294258727674a340ae0d6e64a7231980f9f9a3d12e4b42407aad",
+        "sha256": "d354a7ec6931e6047785f4db12a1f61ec3d43b207fc0790f863818543f8ff0dc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.16"
+      "version": "1.1.19"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -1264,11 +1238,11 @@
       "dependency": "transitive",
       "description": {
         "name": "win32",
-        "sha256": "329edf97fdd893e0f1e3b9e88d6a0e627128cc17cc316a8d67fda8f1451178ba",
+        "sha256": "66814138c3562338d05613a6e368ed8cfb237ad6d64a9e9334be3f309acfca03",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.13.0"
+      "version": "5.14.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -1302,7 +1276,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.8.0-0 <4.0.0",
-    "flutter": ">=3.27.0"
+    "dart": ">=3.8.0 <4.0.0",
+    "flutter": ">=3.29.0"
   }
 }
