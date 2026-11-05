From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kelivo: 1.3.0 -> 1.3.4
Date: Thu, 05 Nov 2026 02:23:23 +0000
Message-ID: <583432.patch.08065af5dbfb@nixpkgs.nixlore.dev>
In-Reply-To: <583432@nixpkgs.nixlore.dev>
References: <583432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583432/commits/08065af5dbfbaa3a186dd3e371404e58e0108dab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kelivo/package.nix       |   4 +-
 pkgs/by-name/ke/kelivo/pubspec.lock.json | 310 +++++++++++++++++------
 2 files changed, 238 insertions(+), 76 deletions(-)

diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index 5bd9e94bfe28..d8c542f5c664 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -13,7 +13,7 @@
 
 flutter344.buildFlutterApplication (finalAttrs: {
   pname = "kelivo";
-  version = "1.3.0";
+  version = "1.3.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ flutter344.buildFlutterApplication (finalAttrs: {
     owner = "Chevey339";
     repo = "kelivo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sQZPgIS6ZPnG1KLIgKCKJzWFnhpvURb+ZQcdsMvNXOk=";
+    hash = "sha256-1CT+mr2hroQQ7wxZGACWkS5aGW5Zy3L87FvcjoRDI8c=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ke/kelivo/pubspec.lock.json b/pkgs/by-name/ke/kelivo/pubspec.lock.json
index 6554f65e81d7..da015cfe2d66 100644
--- a/pkgs/by-name/ke/kelivo/pubspec.lock.json
+++ b/pkgs/by-name/ke/kelivo/pubspec.lock.json
@@ -4,21 +4,21 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "fdcd9f70f9eb80df3bc5ed0fa67280df2595fd481948df8a9ab082e6a40ad04b",
+        "sha256": "cd6add6f846f35fb79f3c315296703c1a24f3cfd7f4739d91a74961c1c7e9f1b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "108.0.0"
+      "version": "100.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "a51c769bff3b6dfbe9d60199b8606d808290702a296bef0c26a4ca391d414e46",
+        "sha256": "6ba98576948803398b69e3a444df24eacdbe12ed699c7014e120ea38552debbf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.4.0"
+      "version": "13.0.0"
     },
     "animations": {
       "dependency": "direct main",
@@ -44,11 +44,11 @@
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
@@ -121,7 +121,7 @@
       "version": "4.3.0"
     },
     "audioplayers_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "audioplayers_platform_interface",
         "sha256": "765f6f0e6dca55cb471c9483fc77700564b3484d19198aca4ebb5147c6c85acb",
@@ -214,11 +214,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "8a5c5761af8e31748bba3c82f68925ace40f3225c3eea25be9beb57eca7cd7a8",
+        "sha256": "45d14a0fb23e018d8287c32fc98d726ce466b231928ed9b9200f29bd3ccd39ae",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.11"
+      "version": "4.0.7"
     },
     "build_config": {
       "dependency": "transitive",
@@ -244,11 +244,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "894c243f6bc32015fec466ce30a6925bd537a77a426ee5bf481120477eb3de67",
+        "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.16.1"
+      "version": "2.15.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -314,11 +314,11 @@
       "dependency": "transitive",
       "description": {
         "name": "clock",
-        "sha256": "e51d50bca3217c9a9fa2b41a30e4a38971133f5f9ec7a3d57bae095007f1d28e",
+        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.3"
+      "version": "1.1.2"
     },
     "code_assets": {
       "dependency": "transitive",
@@ -331,7 +331,7 @@
       "version": "1.2.1"
     },
     "collection": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "collection",
         "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
@@ -420,15 +420,25 @@
       "source": "hosted",
       "version": "1.0.9"
     },
+    "dart_quill_delta": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dart_quill_delta",
+        "sha256": "bddb0b2948bd5b5a328f1651764486d162c59a8ccffd4c63e8b2c5e44be1dac4",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "10.8.3"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "82ade9fc4273f29ed673e33166944465225b4f7fc5d4aaef48605cc751c18fc1",
+        "sha256": "59d53ef8eaed9d288ed9767618e2b31c4fa0383a127db59d5eb2e737a7638a60",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.13"
+      "version": "3.1.9"
     },
     "dbus": {
       "dependency": "transitive",
@@ -440,6 +450,16 @@
       "source": "hosted",
       "version": "0.7.12"
     },
+    "decimal": {
+      "dependency": "direct main",
+      "description": {
+        "name": "decimal",
+        "sha256": "2c3c8b74f2948066d3f42585477aec9cfc48fefd7a723a4d4274a6c71a5c0df7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.6"
+    },
     "desktop_drop": {
       "dependency": "direct main",
       "description": {
@@ -470,6 +490,16 @@
       "source": "hosted",
       "version": "7.0.3"
     },
+    "diff_match_patch": {
+      "dependency": "transitive",
+      "description": {
+        "name": "diff_match_patch",
+        "sha256": "2efc9e6e8f449d0abe15be240e2c2a3bcd977c8d126cfd70598aee60af35c0a4",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.1"
+    },
     "diffutil_dart": {
       "dependency": "direct main",
       "description": {
@@ -513,21 +543,21 @@
       "dependency": "direct main",
       "description": {
         "name": "drift",
-        "sha256": "a21a6a7a9e6a0bcabdf47a9af4247c556d38dc9bfe9f05c4fdf72a488bb57eab",
+        "sha256": "3179e7323b36d1852b42997b92ac72e8abcb61b1d58cfa8c6da9b540ab02a540",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.35.1"
+      "version": "2.35.3"
     },
     "drift_dev": {
       "dependency": "direct dev",
       "description": {
         "name": "drift_dev",
-        "sha256": "e0d16aaa21f3408cbe2dd4bfc56c36cea43e53a537e6613b91380c0924b3bd30",
+        "sha256": "ff4201b38dfbbbc85ffcd85597ad63c7146d2303126241623ebfce89fc4c4bfe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.35.1"
+      "version": "2.35.2"
     },
     "dynamic_color": {
       "dependency": "direct main",
@@ -649,6 +679,16 @@
       "source": "hosted",
       "version": "1.1.1"
     },
+    "fl_chart": {
+      "dependency": "direct main",
+      "description": {
+        "name": "fl_chart",
+        "sha256": "5ed69b8be550c6276c8f0bc25c09704fb061018ed1b1681867ad18fcf477e7b7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.0"
+    },
     "flutter": {
       "dependency": "direct main",
       "description": "flutter",
@@ -681,6 +721,82 @@
       "source": "hosted",
       "version": "0.7.0"
     },
+    "flutter_inappwebview": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_inappwebview",
+        "sha256": "80092d13d3e29b6227e25b67973c67c7210bd5e35c4b747ca908e31eb71a46d5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.1.5"
+    },
+    "flutter_inappwebview_android": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "dependencies/flutter_inappwebview_android",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.1.3"
+    },
+    "flutter_inappwebview_internal_annotations": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_inappwebview_internal_annotations",
+        "sha256": "e30fba942e3debea7b7e6cdd4f0f59ce89dd403a9865193e3221293b6d1544c6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.0"
+    },
+    "flutter_inappwebview_ios": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "dependencies/flutter_inappwebview_ios",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.1.2"
+    },
+    "flutter_inappwebview_macos": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "dependencies/flutter_inappwebview_macos",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.1.2"
+    },
+    "flutter_inappwebview_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_inappwebview_platform_interface",
+        "sha256": "cf5323e194096b6ede7a1ca808c3e0a078e4b33cc3f6338977d75b4024ba2500",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.0+1"
+    },
+    "flutter_inappwebview_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_inappwebview_web",
+        "sha256": "55f89c83b0a0d3b7893306b3bb545ba4770a4df018204917148ebb42dc14a598",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.2"
+    },
+    "flutter_inappwebview_windows": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "dependencies/flutter_inappwebview_windows",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.6.0"
+    },
     "flutter_launcher_icons": {
       "dependency": "direct dev",
       "description": {
@@ -833,15 +949,6 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "gpt_markdown": {
-      "dependency": "direct main",
-      "description": {
-        "path": "dependencies/gpt_markdown",
-        "relative": true
-      },
-      "source": "path",
-      "version": "1.1.7"
-    },
     "graphs": {
       "dependency": "transitive",
       "description": {
@@ -906,11 +1013,11 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
+        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.0.2"
     },
     "hotkey_manager": {
       "dependency": "direct main",
@@ -1189,7 +1296,7 @@
       "version": "0.5.5"
     },
     "irondash_message_channel": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "irondash_message_channel",
         "sha256": "b4101669776509c76133b8917ab8cfc704d3ad92a8c450b92934dd8884a2f060",
@@ -1198,6 +1305,26 @@
       "source": "hosted",
       "version": "0.7.0"
     },
+    "isolate_contactor": {
+      "dependency": "transitive",
+      "description": {
+        "name": "isolate_contactor",
+        "sha256": "6ba8434ceb58238a1389d6365111a3efe7baa1c68a66f4db6d63d351cf6c3a0f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.0"
+    },
+    "isolate_manager": {
+      "dependency": "transitive",
+      "description": {
+        "name": "isolate_manager",
+        "sha256": "22ed0c25f80ec3b5f21e3a55d060f4650afff33f27c2dff34c0f9409d5759ae5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.5+1"
+    },
     "jni": {
       "dependency": "transitive",
       "description": {
@@ -1288,6 +1415,15 @@
       "source": "hosted",
       "version": "5.1.1"
     },
+    "liquid_glass_widgets": {
+      "dependency": "direct main",
+      "description": {
+        "path": "dependencies/liquid_glass_widgets",
+        "relative": true
+      },
+      "source": "path",
+      "version": "1.12.0"
+    },
     "logging": {
       "dependency": "direct main",
       "description": {
@@ -1308,6 +1444,15 @@
       "source": "hosted",
       "version": "3.1.21"
     },
+    "markstream": {
+      "dependency": "direct main",
+      "description": {
+        "path": "dependencies/markstream",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.1.0"
+    },
     "matcher": {
       "dependency": "transitive",
       "description": {
@@ -1328,16 +1473,6 @@
       "source": "hosted",
       "version": "0.13.0"
     },
-    "math_expressions": {
-      "dependency": "direct main",
-      "description": {
-        "name": "math_expressions",
-        "sha256": "218dc65bed4726562bb31c53d8daa3cc824664b26fb72d77bc592757edf74ba0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.7.0"
-    },
     "mcp_client": {
       "dependency": "direct main",
       "description": {
@@ -1391,11 +1526,11 @@
       "dependency": "transitive",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "a1c26117c48cebe5677b0cf0e33a980a79a7c5577effc86f52e5a0d309cdcb60",
+        "sha256": "f9c168717100ae6d9fee9ffb0be379bf1f8b26b0f6bcbd4fdddcd931993a6a72",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.19.3"
+      "version": "0.19.2"
     },
     "nested": {
       "dependency": "transitive",
@@ -1431,11 +1566,11 @@
       "dependency": "transitive",
       "description": {
         "name": "package_config",
-        "sha256": "ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d",
+        "sha256": "f096c55ebb7deb7e384101542bfba8c52696c1b56fca2eb62827989ef2353bbc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "2.2.0"
     },
     "package_info_plus": {
       "dependency": "direct main",
@@ -1518,7 +1653,7 @@
       "version": "2.2.2"
     },
     "path_provider_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "path_provider_platform_interface",
         "sha256": "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda",
@@ -1597,7 +1732,7 @@
       "version": "0.2.1"
     },
     "petitparser": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "petitparser",
         "sha256": "07c8f0b1913bcde1ff0d26e57ace2f3012ccbf2b204e070290dad3bb22797646",
@@ -1637,7 +1772,7 @@
       "version": "2.1.8"
     },
     "pointycastle": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "pointycastle",
         "sha256": "92aa3841d083cc4b0f4709b5c74fd6409a3e6ba833ffc7dc6a8fee096366acf5",
@@ -1736,6 +1871,35 @@
       "source": "hosted",
       "version": "3.2.2"
     },
+    "rational": {
+      "dependency": "direct main",
+      "description": {
+        "name": "rational",
+        "sha256": "cb808fb6f1a839e6fc5f7d8cb3b0a10e1db48b3be102de73938c627f0b636336",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.3"
+    },
+    "re_editor": {
+      "dependency": "direct main",
+      "description": {
+        "path": "dependencies/re_editor",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.10.0"
+    },
+    "re_highlight": {
+      "dependency": "transitive",
+      "description": {
+        "name": "re_highlight",
+        "sha256": "6c4ac3f76f939fb7ca9df013df98526634e17d8f7460e028bd23a035870024f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.3"
+    },
     "recase": {
       "dependency": "transitive",
       "description": {
@@ -1810,11 +1974,11 @@
       "dependency": "transitive",
       "description": {
         "name": "record_use",
-        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
+        "sha256": "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "0.6.0"
     },
     "record_web": {
       "dependency": "transitive",
@@ -1930,11 +2094,11 @@
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "d7dc0630a923883c6328ca31b89aa682bacbf2f8304162d29f7c6aaff03a27a1",
+        "sha256": "223873d106614442ea6f20db5a038685cc5b32a2fba81cdecaefbbae0523f7fa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.1.0"
+      "version": "12.0.2"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
@@ -2126,11 +2290,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "11b6047da8e4eb6c643ccac3d0fda3f9c9e11651695f7da24a85ade8aff15a44",
+        "sha256": "a603f1fb984a7391ae5978d1b92bfaaa08b350dca5c825256f925818f7943bf5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.2.4"
     },
     "source_span": {
       "dependency": "transitive",
@@ -2176,11 +2340,11 @@
       "dependency": "direct main",
       "description": {
         "name": "sqlite3",
-        "sha256": "cc62d72dbf16bb1f6ae8954b238016de1473e53df060ed0c332eed0a41dd1848",
+        "sha256": "4c7fe79840389aaeaf05fd093f795b631b5a98e2bd28d54e555c100f4a9c7a1c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.7.0"
+      "version": "3.5.2"
     },
     "sqlparser": {
       "dependency": "transitive",
@@ -2196,11 +2360,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "277654b3034d17ac6f9f1cb5595db011b1d5d41e8806866db28e0abaa101c490",
+        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.12.2"
+      "version": "1.12.1"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -2243,7 +2407,7 @@
       "version": "0.9.1"
     },
     "super_native_extensions": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "super_native_extensions",
         "sha256": "b9611dcb68f1047d6f3ef11af25e4e68a21b1a705bbcc3eb8cb4e9f5c3148569",
@@ -2352,7 +2516,7 @@
       "version": "0.7.12"
     },
     "timezone": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "timezone",
         "sha256": "2236ec079a174ce07434e89fcd3fcda430025eb7692244139a9cf54fdcf1fc7d",
@@ -2471,7 +2635,7 @@
       "version": "3.2.6"
     },
     "url_launcher_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "url_launcher_platform_interface",
         "sha256": "552f8a1e663569be95a8190206a38187b531910283c3e982193e4f2733f01029",
@@ -2531,13 +2695,12 @@
       "version": "1.1.13"
     },
     "vector_graphics_compiler": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
-        "name": "vector_graphics_compiler",
-        "sha256": "4dca4feb77dc3ec7f6e27e49c53241eb8217f55e4f9b12599a27f8903bca5682",
-        "url": "https://pub.dev"
+        "path": "dependencies/vector_graphics_compiler",
+        "relative": true
       },
-      "source": "hosted",
+      "source": "path",
       "version": "1.3.0"
     },
     "vector_math": {
@@ -2551,7 +2714,7 @@
       "version": "2.4.3"
     },
     "vm_service": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "vm_service",
         "sha256": "5f37239c4851efcef929cea7824e76df7f2f0970aef85d66bbc430afa40e72f0",
@@ -2641,7 +2804,7 @@
       "version": "4.14.1"
     },
     "webview_flutter_android": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "webview_flutter_android",
         "sha256": "4de8b3d1ff4ebe1bdb42e68a5e4f809194a3cb0117a8f495f590004f00da3964",
@@ -2651,7 +2814,7 @@
       "version": "4.14.1"
     },
     "webview_flutter_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "webview_flutter_platform_interface",
         "sha256": "1221c1b12f5278791042f2ec2841743784cf25c5a644e23d6680e5d718824f04",
@@ -2673,11 +2836,10 @@
     "webview_windows": {
       "dependency": "direct main",
       "description": {
-        "name": "webview_windows",
-        "sha256": "47fcad5875a45db29dbb5c9e6709bf5c88dcc429049872701343f91ed7255730",
-        "url": "https://pub.dev"
+        "path": "dependencies/webview_windows",
+        "relative": true
       },
-      "source": "hosted",
+      "source": "path",
       "version": "0.4.0"
     },
     "win32": {
