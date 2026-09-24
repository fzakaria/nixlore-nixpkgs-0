From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: 0.9.2 -> 0.9.7
Date: Thu, 24 Sep 2026 08:21:58 +0000
Message-ID: <566417.patch.2c52606c24fe@nixpkgs.nixlore.dev>
In-Reply-To: <566417@nixpkgs.nixlore.dev>
References: <566417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566417/commits/2c52606c24fe14932aa54b189c3b68ee78e097af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/git-hashes.json   |   2 +-
 pkgs/by-name/ma/mangayomi/package.nix       |   4 +-
 pkgs/by-name/ma/mangayomi/pubspec.lock.json | 146 +++++++++++++++-----
 3 files changed, 111 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/git-hashes.json b/pkgs/by-name/ma/mangayomi/git-hashes.json
index 5a33f28f92ed..fac1a5d0a497 100644
--- a/pkgs/by-name/ma/mangayomi/git-hashes.json
+++ b/pkgs/by-name/ma/mangayomi/git-hashes.json
@@ -6,7 +6,7 @@
   "flutter_qjs": "sha256-sEcc87UV2xaXagv70YJO1cq9DVuck+Gq+Ch2MrZl7Zs=",
   "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
   "isar_community_generator": "sha256-4M5nmNvWGJK5CdK4oMrhFjOTdcGg5wo15zDruVEa97k=",
-  "m_extension_server": "sha256-Hi8/H3nFaY59FS9zaMRmXRV9wOgSiC5wU73X7/CUn5A=",
+  "m_extension_server": "sha256-TbnFcwtvZ/XvOcYCmDjIocUjKBktlwId7BB6nr3oT8c=",
   "media_kit": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
   "media_kit_libs_android_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
   "media_kit_libs_ios_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 27e8c8d3cd86..263f9e25fd52 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.9.2";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-7geEJynXq2OcCLhTtm8KxvfuCagI5grCUUQ0K7jFkcY=";
+    hash = "sha256-5ZjyG3NRati8IWGI2QpV0Ywu9sAI4vrFGRJorH5MbQk=";
   };
 
   metaCommon = {
diff --git a/pkgs/by-name/ma/mangayomi/pubspec.lock.json b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
index 8e02c3d9e4e1..c439a1180e12 100644
--- a/pkgs/by-name/ma/mangayomi/pubspec.lock.json
+++ b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
@@ -30,6 +30,16 @@
       "source": "hosted",
       "version": "0.1.11"
     },
+    "android_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "android_file_picker",
+        "sha256": "014c74ab48d452c3252465682375a7fe6ddf56abb908ec361f207a3c4ffb2444",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.1"
+    },
     "antlr4": {
       "dependency": "transitive",
       "description": {
@@ -84,11 +94,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "ace891da0862b0e4cabbb064ee3fd87b2728b898949fdb366d83fe98342c9f19",
+        "sha256": "6c5bcd986e06b94e3c40244af471750840a3d2341d1f9763a1100a14add517b4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.0"
+      "version": "4.3.0"
     },
     "args": {
       "dependency": "transitive",
@@ -264,11 +274,11 @@
       "dependency": "direct main",
       "description": {
         "name": "code_assets",
-        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
+        "sha256": "cfd4f5f575a49c5f10ca856e9846073f1e6c3ee94912377eea5f6cefc5272941",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "2.0.0"
     },
     "code_builder": {
       "dependency": "transitive",
@@ -281,7 +291,7 @@
       "version": "4.11.1"
     },
     "collection": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "collection",
         "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
@@ -374,11 +384,11 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "7ed8ce4159d342eec4c65f4ea6eec57adaf9365404378541f38efc1da20a5b3d",
+        "sha256": "e9dfe7fac704028f8928cbe4028a0be5e8a709498e8daf8247de99e99a32aef3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.0.2"
     },
     "d4rt": {
       "dependency": "direct main",
@@ -556,11 +566,11 @@
       "dependency": "direct main",
       "description": {
         "name": "ffigen",
-        "sha256": "b7803707faeec4ce3c1b0c2274906504b796e3b70ad573577e72333bd1c9b3ba",
+        "sha256": "31b2ca630cede89babbbf31688d20b735967c51bf60572b06ec16718e5a7f1ec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "20.1.1"
+      "version": "22.0.0"
     },
     "file": {
       "dependency": "transitive",
@@ -576,11 +586,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "fdc6a37f715d19f35b131decf1ce39242eeed5ddae18c0818c3eccb731ab76be",
+        "sha256": "9be6aac79508dbcf8dac80a4fb20f27ce6f910837ca27e3670b9295995cc0110",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "12.3.0"
+    },
+    "file_picker_darwin": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_darwin",
+        "sha256": "59fa5394cfa5b6dc8bf491630cb17077b77b844adbb840df371e7be5355d6cf6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
+    },
+    "file_picker_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_linux",
+        "sha256": "bd52ff1e0048f29df95f913c55ad2991c72791d93e6c42241912c4bdee946cb9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
+    "file_picker_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_platform_interface",
+        "sha256": "0355558fd9af6da499d18e333d6b3beb44b0bf19e00933fccd15d18eb8d0e9ca",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.4.0"
+    },
+    "file_picker_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_web",
+        "sha256": "935560a9d29fa6f006f2855addebb88e88d438e13627d4cc24187033c106f227",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.0.0-beta.7"
+      "version": "3.1.0"
     },
     "fixnum": {
       "dependency": "direct main",
@@ -811,11 +861,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "15e8c8fe269fdf7d469b23008ab3df521c8b826ed345820532364c31bdebace6",
+        "sha256": "d87713a152ee2f255117bdbbf43da1dea1797e0551e499e0334f0c9dcfafddd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.0"
+      "version": "11.1.1"
     },
     "flutter_secure_storage_darwin": {
       "dependency": "transitive",
@@ -841,11 +891,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_platform_interface",
-        "sha256": "788060052712555182aba55ecb5f8b6e5cb9cfe8f776c83249a61fe3ce877db4",
+        "sha256": "4bc033841169d07f690d46d89dbc3f5305b6562820822445384c82e0866e2719",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.3"
+      "version": "2.1.0"
     },
     "flutter_secure_storage_web": {
       "dependency": "transitive",
@@ -964,11 +1014,11 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "d7a3576cb312649eaa51f2356450aed686085fb58fcdebda5b359aa951eef7ea",
+        "sha256": "008ab21d89d0de8ccd79586838f7533f126c2d894f50bf25f2947888d3c225b5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "17.5.0"
+      "version": "18.0.1"
     },
     "google_fonts": {
       "dependency": "direct main",
@@ -1104,11 +1154,11 @@
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "1976370a4df3091bb0f72409c187ad1f9132a818bc6b95ca59c0bae1c75c688e",
+        "sha256": "a1e7f4951e538a568e14b856702afc9ae1d2f4b202daced8d22c1b9cd211ce89",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.9.2"
+      "version": "4.10.1"
     },
     "infinite_listview": {
       "dependency": "transitive",
@@ -1386,11 +1436,11 @@
       "description": {
         "path": ".",
         "ref": "HEAD",
-        "resolved-ref": "52dfe44bb19621a0adbd5d871d2fb47971e8ea47",
+        "resolved-ref": "afb3908993f0a249e6e597fbb74f719c9bdd0fcf",
         "url": "https://github.com/kodjodevf/m_extension_server.git"
       },
       "source": "git",
-      "version": "0.0.8"
+      "version": "0.0.9"
     },
     "marquee": {
       "dependency": "direct main",
@@ -1422,6 +1472,16 @@
       "source": "hosted",
       "version": "0.13.0"
     },
+    "material_ui": {
+      "dependency": "transitive",
+      "description": {
+        "name": "material_ui",
+        "sha256": "fbfb53cab6c4629438feeade5f3d305f72944bc9d9f25786b19106d32b80ec45",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
+    },
     "media_kit": {
       "dependency": "direct main",
       "description": {
@@ -1544,11 +1604,11 @@
       "dependency": "direct main",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "a1c26117c48cebe5677b0cf0e33a980a79a7c5577effc86f52e5a0d309cdcb60",
+        "sha256": "9d233b6f2d9c52e1a2b5fbe70451d2c10ac674d3bb419d0ec8de14989d437c26",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.19.3"
+      "version": "0.19.4"
     },
     "nm": {
       "dependency": "transitive",
@@ -1584,11 +1644,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e",
+        "sha256": "ad56fd53a78ff6b1472fa59ff2a4e8b8ccabafc586fc263a1dfad0b99b5553e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.0"
+      "version": "9.6.0"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1821,6 +1881,16 @@
       "source": "hosted",
       "version": "6.5.2"
     },
+    "process": {
+      "dependency": "transitive",
+      "description": {
+        "name": "process",
+        "sha256": "4242ba3508d37e01808bdf71ad1d5bb93a8d671bf2e7450e6b1b353fb0808891",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.6"
+    },
     "protobuf": {
       "dependency": "direct main",
       "description": {
@@ -1885,11 +1955,11 @@
       "dependency": "direct main",
       "description": {
         "name": "re_editor",
-        "sha256": "73e5daf7041b382c07ed707d5efd2d0a53851bb9eb6d6987260229ae0ed2f458",
+        "sha256": "66671c4774a6b4c5254c9a53ab35a083e7e7da9ae371c519bcf491c70a2a4e56",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.0"
+      "version": "0.10.0"
     },
     "re_highlight": {
       "dependency": "direct main",
@@ -2100,16 +2170,6 @@
       "source": "hosted",
       "version": "0.2.2"
     },
-    "scrollable_positioned_list": {
-      "dependency": "direct main",
-      "description": {
-        "name": "scrollable_positioned_list",
-        "sha256": "1b54d5f1329a1e263269abc9e2543d90806131aa14fe7c6062a8054d57249287",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.3.8"
-    },
     "share_plus": {
       "dependency": "direct main",
       "description": {
@@ -2616,6 +2676,16 @@
       "source": "hosted",
       "version": "0.0.4"
     },
+    "windows_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "windows_file_picker",
+        "sha256": "62e6e6e115231d1d1d71c7b5883b4091ce3e0190e49548dfb0ff8cba8d91ad96",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.0"
+    },
     "xdg_directories": {
       "dependency": "transitive",
       "description": {
@@ -2688,7 +2758,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.1 <4.0.0",
+    "dart": ">=3.13.4 <4.0.0",
     "flutter": ">=3.44.0"
   }
 }
