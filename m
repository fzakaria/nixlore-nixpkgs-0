From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wox: 2.0.0-beta.6 -> 2.0.0-beta.7
Date: Thu, 25 Dec 2025 11:38:22 +0000
Message-ID: <474080.patch.7f852258d7c6@nixpkgs.nixlore.dev>
In-Reply-To: <474080@nixpkgs.nixlore.dev>
References: <474080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474080/commits/7f852258d7c60aa33c85d1af867f8999fce9f799
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wox/package.nix       | 12 ++--
 pkgs/by-name/wo/wox/pubspec.lock.json | 98 ++++++++++++++++-----------
 2 files changed, 65 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 46e6827680f8..9ce3e2e12037 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  flutter335,
+  flutter338,
   keybinder3,
   nodejs,
   pnpm_9,
@@ -24,13 +24,13 @@
 }:
 
 let
-  version = "2.0.0-beta.6";
+  version = "2.0.0-beta.7";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${version}";
-    hash = "sha256-IZuk2ZADagJJuwS6X+gSAE0hjZQpvz8o0xR7TJWnCNY=";
+    hash = "sha256-uKnuzuR+Qd5yP45kPJELBz8v+LrZEMIHl9I07nNPZpE=";
   };
 
   metaCommon = {
@@ -40,7 +40,7 @@ let
     maintainers = [ ];
   };
 
-  ui-flutter = flutter335.buildFlutterApplication {
+  ui-flutter = flutter338.buildFlutterApplication {
     pname = "wox-ui-flutter";
     inherit version src;
 
@@ -79,7 +79,7 @@ let
         ;
       pnpm = pnpm_9;
       fetcherVersion = 2;
-      hash = "sha256-OyXYuUCvT9I5xusouoBG9CX4Efl+aTZAYSkOBVDzQVs=";
+      hash = "sha256-BO3QsybMxbyBhwM6XVmS6s5jGJljyxE1PRUSAreE17Y=";
     };
 
     buildPhase = ''
@@ -159,7 +159,7 @@ buildGoModule {
     sed -i '/^	"path"$/d' plugin/host/host_python.go
   '';
 
-  vendorHash = "sha256-P62Q9oRRodo71n/9jzJqlsDvPkia2SQsRq28AhJ1Wno=";
+  vendorHash = "sha256-UMbhTV6fm9a2SVDsvwV1w9e4pPUhCdTi5FNVf8Rl3XM=";
 
   proxyVendor = true;
 
diff --git a/pkgs/by-name/wo/wox/pubspec.lock.json b/pkgs/by-name/wo/wox/pubspec.lock.json
index 9d977984fe1b..ea0a04be8f10 100644
--- a/pkgs/by-name/wo/wox/pubspec.lock.json
+++ b/pkgs/by-name/wo/wox/pubspec.lock.json
@@ -130,15 +130,25 @@
       "source": "hosted",
       "version": "3.0.6"
     },
+    "dbus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dbus",
+        "sha256": "79e0c23480ff85dc68de79e2cd6334add97e48f7f4865d17686dd6ea81a47e8c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.11"
+    },
     "desktop_drop": {
       "dependency": "direct main",
       "description": {
         "name": "desktop_drop",
-        "sha256": "03abf1c0443afdd1d65cf8fa589a2f01c67a11da56bbb06f6ea1de79d5628e94",
+        "sha256": "e70b46b2d61f1af7a81a40d1f79b43c28a879e30a4ef31e87e9c27bea4d784e8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.7.0"
     },
     "device_info_plus": {
       "dependency": "transitive",
@@ -254,11 +264,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "ab13ae8ef5580a411c458d6207b6774a6c237d77ac37011b13994879f68a8810",
+        "sha256": "7872545770c277236fd32b022767576c562ba28366204ff1a5628853cf8f2200",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.7"
+      "version": "10.3.7"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -320,11 +330,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "flutter_lints",
-        "sha256": "3f41d009ba7172d5ff9be5f6e6e6abb4300e263aab8866d2a0842ed2a70f8f0c",
+        "sha256": "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "6.0.0"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
@@ -368,16 +378,6 @@
       "source": "hosted",
       "version": "2.0.0"
     },
-    "fuzzywuzzy": {
-      "dependency": "direct main",
-      "description": {
-        "name": "fuzzywuzzy",
-        "sha256": "3004379ffd6e7f476a0c2091f38f16588dc45f67de7adf7c41aa85dec06b432c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.0"
-    },
     "get": {
       "dependency": "direct main",
       "description": {
@@ -542,11 +542,11 @@
       "dependency": "transitive",
       "description": {
         "name": "lints",
-        "sha256": "976c774dd944a42e83e2467f4cc670daef7eed6295b10b36ae8c85bcbf828235",
+        "sha256": "a5e2b223cb7c9c8efdc663ef484fdd95bb243bff242ef5b13e26883547fce9a0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "6.0.0"
     },
     "logger": {
       "dependency": "direct main",
@@ -642,11 +642,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "e3641ec5d63ebf0d9b41bd43201a66e3fc79a65db5f61fc181f04cd27aab950c",
+        "sha256": "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.16.0"
+      "version": "1.17.0"
     },
     "mime": {
       "dependency": "transitive",
@@ -928,81 +928,91 @@
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_core",
-        "sha256": "bee87cdfe527b31705190162e3bd27bf468d591ae7c68182244bdfd94e21f737",
+        "sha256": "e1fdfcc3ed7e1f040ba95838780b2eb1857e3e5eccb817fbe94ea2b09c35eac4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "syncfusion_flutter_pdf": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_pdf",
-        "sha256": "08fc998934dab953e980ab3b98482e994beda2e736b88c9fec99cdcf04036509",
+        "sha256": "4077abff3d3dcae757317c0a85cb607b98cc6ea8f3b47c7d8488d4144ef01a9f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "syncfusion_flutter_pdfviewer": {
       "dependency": "direct main",
       "description": {
         "name": "syncfusion_flutter_pdfviewer",
-        "sha256": "240c3c50e5a9a0ed2ca9d0449414f83ddcb09dafc798362bf8d8db11dabffdfe",
+        "sha256": "4bb3cdff34fe937430fdd0b5d6488f6a68efa8cfe08c73cc4b19d2a879dde057",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.1.21"
     },
     "syncfusion_flutter_signaturepad": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_flutter_signaturepad",
-        "sha256": "903dcd8a6afcd94488be296f9e45c28e2ea6634849eccb70066e310db4198edc",
+        "sha256": "56c35321879b900f59a91e0758af7ca66973447bfdaeb643fe1da0084cbc5b22",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
+    },
+    "syncfusion_pdfviewer_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "syncfusion_pdfviewer_linux",
+        "sha256": "bae7feb109b38ecf9f8be99bd032503adf98e56da048307a17af8515d0f9d2ed",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "31.2.18"
     },
     "syncfusion_pdfviewer_macos": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_macos",
-        "sha256": "529befb03610bc5f647ddba84150355bea18a25f5ce8329f3065971a498b89d1",
+        "sha256": "5c02ead2a430cd3f203639ede38ce2e06fb6c8aab6791b0d15c01436f882f482",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "syncfusion_pdfviewer_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_platform_interface",
-        "sha256": "e27a16b987b7b0d241a153ac96119c2bf753075cae93301e0143ebf7c139503b",
+        "sha256": "65641e064385ac65253930ec96a6edc2eea781c9e15bf3d5fa15e459037817e7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "syncfusion_pdfviewer_web": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_web",
-        "sha256": "1cf1d8f8871fd421e454e7e38f1044b6b170bb0201a5bee8634210d27aa79e2e",
+        "sha256": "c55201d9eda49f543b9ad21f539b0f5fbe45ca1a3b30081ee471eb4dff7132f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "syncfusion_pdfviewer_windows": {
       "dependency": "transitive",
       "description": {
         "name": "syncfusion_pdfviewer_windows",
-        "sha256": "cc6826cdae73657d010bd4480b5c6f06a78589e86185eeec9f6ec931c4c4276a",
+        "sha256": "1b706e58a95c794687d037e055cf0580370ceee27a59a8cd4e14368534161af8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "29.2.11"
+      "version": "31.2.18"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1018,11 +1028,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "522f00f556e73044315fa4585ec3270f1808a4b186c936e612cab0b565ff1e00",
+        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.6"
+      "version": "0.7.7"
     },
     "tuple": {
       "dependency": "transitive",
@@ -1054,6 +1064,16 @@
       "source": "hosted",
       "version": "0.1.3"
     },
+    "universal_platform": {
+      "dependency": "transitive",
+      "description": {
+        "name": "universal_platform",
+        "sha256": "64e16458a0ea9b99260ceb5467a214c1f298d647c659af1bff6d3bf82536b1ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
     "url_launcher": {
       "dependency": "direct main",
       "description": {
@@ -1277,6 +1297,6 @@
   },
   "sdks": {
     "dart": ">=3.8.0 <4.0.0",
-    "flutter": ">=3.29.0"
+    "flutter": ">=3.35.1"
   }
 }
