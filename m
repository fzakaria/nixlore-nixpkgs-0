From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.3.9 -> 2.4.2
Date: Tue, 03 Nov 2026 21:49:32 +0000
Message-ID: <582840.patch.9a2ab2fac106@nixpkgs.nixlore.dev>
In-Reply-To: <582840@nixpkgs.nixlore.dev>
References: <582840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582840/commits/9a2ab2fac10669916bc5392a112d70d9b6bc59a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  4 +-
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 64 +++++++++++++++++-------
 3 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 85ca5eabd7e2..ca461b4500ac 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,7 +2,7 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-MJ7fccGYDLaH0H1FQ0A/hCYBHTe6Kkn/BFKe07bASgY=",
-  "media_kit_video": "sha256-MJ7fccGYDLaH0H1FQ0A/hCYBHTe6Kkn/BFKe07bASgY=",
+  "media_kit": "sha256-6XyAyXlxHDLPBNMNgmA30s06w8QrOj/eddtsIsqw5MI=",
+  "media_kit_video": "sha256-6XyAyXlxHDLPBNMNgmA30s06w8QrOj/eddtsIsqw5MI=",
   "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 5ab62ae73c79..4c7f070a507f 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.3.9";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-OHfWH+lkgriMH8d3xQxhFI+moPfNrYa/udoRZ8FKlqM=";
+    hash = "sha256-XummzXmaTp+0psOtUTwrEnbwPYKtRXtbVneQpNtn9Js=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 3e4ca37aa4e4..04f3b21c1a7f 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -40,6 +40,46 @@
       "source": "hosted",
       "version": "4.13.2"
     },
+    "app_links": {
+      "dependency": "direct main",
+      "description": {
+        "name": "app_links",
+        "sha256": "08ba88bf19d9edea33130cb71c8ced2cb982b4e00b82efef4a434d1357bc69c3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.2.2"
+    },
+    "app_links_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "app_links_linux",
+        "sha256": "9ccb5802085a1e57bb07b6256fd1d61a78c7ec104944d4965e62938b4fefd9cb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.4"
+    },
+    "app_links_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "app_links_platform_interface",
+        "sha256": "7546f09a6e93f4a2df2fe2bd40a5c6c64310ac461b036d82b43033be7a59f809",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.4"
+    },
+    "app_links_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "app_links_web",
+        "sha256": "382d32c6f486f15b1d7f5d6a37a70a481a4fc08382eef419d373169921a3e765",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.5"
+    },
     "archive": {
       "dependency": "transitive",
       "description": {
@@ -132,16 +172,6 @@
       "source": "hosted",
       "version": "0.2.3"
     },
-    "audio_video_progress_bar": {
-      "dependency": "direct main",
-      "description": {
-        "name": "audio_video_progress_bar",
-        "sha256": "552b1f73c56c4c88407999e0a8507176f60c56de3e6d63bc20a0eab48467d4c9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.3"
-    },
     "auto_injector": {
       "dependency": "transitive",
       "description": {
@@ -487,11 +517,11 @@
       "dependency": "direct main",
       "description": {
         "name": "ech_http",
-        "sha256": "0fb7ae7fcc44e4a015e2b19a98c04d72cf65079467d61c1142c22fdc21fc4d2d",
+        "sha256": "7b179bbb0cba2f517d5f8fc526e6bb98d96530e6d7a75f7057fce74652967643",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.1"
+      "version": "0.2.3"
     },
     "equatable": {
       "dependency": "transitive",
@@ -1221,8 +1251,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
-        "resolved-ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
+        "ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
+        "resolved-ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1232,8 +1262,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
-        "resolved-ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
+        "ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
+        "resolved-ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2388,7 +2418,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.11.0 <4.0.0",
+    "dart": ">=3.12.0 <4.0.0",
     "flutter": "3.47.7"
   }
 }
