From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wox: 2.0.0-beta.3 -> 2.0.0-beta.4
Date: Sun, 24 Aug 2025 10:58:37 +0000
Message-ID: <436441.patch.016140d8abd1@nixpkgs.nixlore.dev>
In-Reply-To: <436441@nixpkgs.nixlore.dev>
References: <436441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436441/commits/016140d8abd1a914bf3a5f94d87cb4b96f66dfdf
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wox/package.nix       |  16 ++--
 pkgs/by-name/wo/wox/pubspec.lock.json | 102 +++-----------------------
 2 files changed, 19 insertions(+), 99 deletions(-)

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 45ca8af4d834..90e105a18de2 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -8,7 +8,7 @@
   pnpm_9,
   python3Packages,
   writableTmpDirAsHomeHook,
-  buildGoModule,
+  buildGo125Module,
   pkg-config,
   autoPatchelfHook,
   xorg,
@@ -22,13 +22,13 @@
 }:
 
 let
-  version = "2.0.0-beta.3";
+  version = "2.0.0-beta.4";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${version}";
-    hash = "sha256-z/fVRs5mflBhkeTazK9zg5WTYqDpqiXWEcNepEHg2k8=";
+    hash = "sha256-KOndb8snDk1BwOontI5G9wnBBvO8KV85YF5zzp95t/M=";
   };
 
   metaCommon = {
@@ -74,8 +74,8 @@ let
         src
         sourceRoot
         ;
-      fetcherVersion = 1;
-      hash = "sha256-4Xj6doUHFoZSwel+cPnr2m3rfvlxNmQCppm5gXGIEtU=";
+      fetcherVersion = 2;
+      hash = "sha256-HhdMwVNt7178EQlZGpTiTySBp8GR9tBpUaikEWt1BGY=";
     };
 
     buildPhase = ''
@@ -137,7 +137,7 @@ let
     };
   };
 in
-buildGoModule {
+buildGo125Module {
   pname = "wox";
   inherit version src;
 
@@ -154,7 +154,7 @@ buildGoModule {
       --replace-fail "Exec=%s" "Exec=wox"
   '';
 
-  vendorHash = "sha256-PW8upRPhv4UDnXvI+0b61c4jKkTrxzFuobF7x+qxY74=";
+  vendorHash = "sha256-Ft4X2woSf0ib0Z8dAwf0VAFQv0ck9nVs7EnpWgGi2+0=";
 
   proxyVendor = true;
 
@@ -200,7 +200,7 @@ buildGoModule {
   ];
 
   postInstall = ''
-    install -Dm644 ../assets/app.png $out/share/pixmaps/wox.png
+    install -Dm644 ../assets/app.png $out/share/icons/hicolor/1024x1024/apps/wox.png
   '';
 
   meta = metaCommon // {
diff --git a/pkgs/by-name/wo/wox/pubspec.lock.json b/pkgs/by-name/wo/wox/pubspec.lock.json
index 98cc0213f681..43e007359e10 100644
--- a/pkgs/by-name/wo/wox/pubspec.lock.json
+++ b/pkgs/by-name/wo/wox/pubspec.lock.json
@@ -326,86 +326,6 @@
       "source": "hosted",
       "version": "0.1.6"
     },
-    "flutter_inappwebview": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_inappwebview",
-        "sha256": "80092d13d3e29b6227e25b67973c67c7210bd5e35c4b747ca908e31eb71a46d5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "6.1.5"
-    },
-    "flutter_inappwebview_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_android",
-        "sha256": "62557c15a5c2db5d195cb3892aab74fcaec266d7b86d59a6f0027abd672cddba",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.3"
-    },
-    "flutter_inappwebview_internal_annotations": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_internal_annotations",
-        "sha256": "787171d43f8af67864740b6f04166c13190aa74a1468a1f1f1e9ee5b90c359cd",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.0"
-    },
-    "flutter_inappwebview_ios": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_ios",
-        "sha256": "5818cf9b26cf0cbb0f62ff50772217d41ea8d3d9cc00279c45f8aabaa1b4025d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.2"
-    },
-    "flutter_inappwebview_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_macos",
-        "sha256": "c1fbb86af1a3738e3541364d7d1866315ffb0468a1a77e34198c9be571287da1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.2"
-    },
-    "flutter_inappwebview_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_platform_interface",
-        "sha256": "cf5323e194096b6ede7a1ca808c3e0a078e4b33cc3f6338977d75b4024ba2500",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.3.0+1"
-    },
-    "flutter_inappwebview_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_web",
-        "sha256": "55f89c83b0a0d3b7893306b3bb545ba4770a4df018204917148ebb42dc14a598",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.2"
-    },
-    "flutter_inappwebview_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_inappwebview_windows",
-        "sha256": "8b4d3a46078a2cdc636c4a3d10d10f2a16882f6be607962dbfff8874d1642055",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.6.0"
-    },
     "flutter_lints": {
       "dependency": "direct dev",
       "description": {
@@ -598,31 +518,31 @@
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "6bb818ecbdffe216e81182c2f0714a2e62b593f4a4f13098713ff1685dfb6ab0",
+        "sha256": "8dcda04c3fc16c14f48a7bb586d4be1f0d1572731b6d81d51772ef47c02081e0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.9"
+      "version": "11.0.1"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_flutter_testing",
-        "sha256": "f8b613e7e6a13ec79cfdc0e97638fddb3ab848452eff057653abd3edba760573",
+        "sha256": "1dbc140bb5a23c75ea9c4811222756104fbcd1a27173f0c34ca01e16bea473c1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.9"
+      "version": "3.0.10"
     },
     "leak_tracker_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_testing",
-        "sha256": "6ba465d5d76e67ddf503e1161d1f4a6bc42306f9d66ca1e8f079a47290fb06d3",
+        "sha256": "8d5a2d49f4a66b49744b23b018848400d23e54caf9463f4eb20df3eb8acb2eb1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.1"
+      "version": "3.0.2"
     },
     "linked_scroll_controller": {
       "dependency": "transitive",
@@ -1124,11 +1044,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "fb31f383e2ee25fbbfe06b40fe21e1e458d14080e3c67e7ba0acfde4df4e0bbd",
+        "sha256": "522f00f556e73044315fa4585ec3270f1808a4b186c936e612cab0b565ff1e00",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.4"
+      "version": "0.7.6"
     },
     "tuple": {
       "dependency": "transitive",
@@ -1284,11 +1204,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "80b3257d1492ce4d091729e3a67a60407d227c27241d6927be0130c98e741803",
+        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.4"
+      "version": "2.2.0"
     },
     "visibility_detector": {
       "dependency": "transitive",
@@ -1382,7 +1302,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.7.0 <4.0.0",
+    "dart": ">=3.8.0-0 <4.0.0",
     "flutter": ">=3.27.0"
   }
 }
