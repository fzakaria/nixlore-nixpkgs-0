From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneanime: 1.4.3 -> 1.4.4
Date: Sun, 07 Dec 2025 17:37:19 +0000
Message-ID: <468736.patch.7434ab272a14@nixpkgs.nixlore.dev>
In-Reply-To: <468736@nixpkgs.nixlore.dev>
References: <468736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468736/commits/7434ab272a14fdb427c4f150d38a390ac32bd8ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/git-hashes.json   |  16 +--
 pkgs/by-name/on/oneanime/package.nix       |   4 +-
 pkgs/by-name/on/oneanime/pubspec.lock.json | 146 ++++-----------------
 3 files changed, 33 insertions(+), 133 deletions(-)

diff --git a/pkgs/by-name/on/oneanime/git-hashes.json b/pkgs/by-name/on/oneanime/git-hashes.json
index eec2874f8e55..7dd1da1a3983 100644
--- a/pkgs/by-name/on/oneanime/git-hashes.json
+++ b/pkgs/by-name/on/oneanime/git-hashes.json
@@ -1,10 +1,10 @@
 {
-  "media_kit": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_android_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_ios_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_linux": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_macos_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_windows_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY="
+  "media_kit": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_android_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_ios_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_linux": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_macos_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_windows_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s="
 }
diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index a4a910653370..e037c991c751 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -56,13 +56,13 @@ let
     };
   });
 
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "oneAnime";
     tag = version;
-    hash = "sha256-dDXDBem2G/CSGOiHTAtMZ9PrTj8b1zIiqabh/dNiSkQ=";
+    hash = "sha256-4EieR+Wys7vK+0/pWF5MkA71EeChThVGJ8J5x/8k8nA=";
   };
 in
 flutter335.buildFlutterApplication {
diff --git a/pkgs/by-name/on/oneanime/pubspec.lock.json b/pkgs/by-name/on/oneanime/pubspec.lock.json
index 1b22195ce3f3..0a0a3fdeb1e6 100644
--- a/pkgs/by-name/on/oneanime/pubspec.lock.json
+++ b/pkgs/by-name/on/oneanime/pubspec.lock.json
@@ -10,16 +10,6 @@
       "source": "hosted",
       "version": "67.0.0"
     },
-    "adaptive_theme": {
-      "dependency": "direct main",
-      "description": {
-        "name": "adaptive_theme",
-        "sha256": "caa49b4c73b681bf12a641dff77aa1383262a00cf38b9d1a25b180e275ba5ab9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.7.0"
-    },
     "analyzer": {
       "dependency": "transitive",
       "description": {
@@ -174,11 +164,11 @@
       "dependency": "direct main",
       "description": {
         "name": "canvas_danmaku",
-        "sha256": "98fd90f257ffe93bd6a0bd857d92f40172767fc77ffb48b2379ac692e62150eb",
+        "sha256": "59018315feefe497dd6b5a5c8059a1c40a4849b985f273704acc2faf20cd0d98",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.7"
+      "version": "0.3.1"
     },
     "characters": {
       "dependency": "transitive",
@@ -788,8 +778,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -799,8 +789,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -810,8 +800,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -821,8 +811,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -832,8 +822,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -843,8 +833,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -854,8 +844,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -865,8 +855,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "8c4b795d373243d1d64fea932ba497696fd89925",
-        "resolved-ref": "8c4b795d373243d1d64fea932ba497696fd89925",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -876,11 +866,11 @@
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
@@ -1222,16 +1212,6 @@
       "source": "hosted",
       "version": "2.1.0"
     },
-    "screen_pixel": {
-      "dependency": "direct main",
-      "description": {
-        "name": "screen_pixel",
-        "sha256": "b7310d81d98289ba1d6fb381ec95094b30b43ee1e901fefb65a3cf4de7d77e6b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.0.3"
-    },
     "screen_retriever": {
       "dependency": "transitive",
       "description": {
@@ -1282,76 +1262,6 @@
       "source": "hosted",
       "version": "0.2.0"
     },
-    "shared_preferences": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences",
-        "sha256": "6e8bf70b7fef813df4e9a36f658ac46d107db4b4cfe1048b477d4e453a8159f5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.5.3"
-    },
-    "shared_preferences_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_android",
-        "sha256": "20cbd561f743a342c76c151d6ddb93a9ce6005751e7aa458baad3858bfbfb6ac",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.10"
-    },
-    "shared_preferences_foundation": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_foundation",
-        "sha256": "6a52cfcdaeac77cad8c97b539ff688ccfc458c007b4db12be584fbe5c0e49e03",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.5.4"
-    },
-    "shared_preferences_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_linux",
-        "sha256": "580abfd40f415611503cae30adf626e6656dfb2f0cee8f465ece7b6defb40f2f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
-    "shared_preferences_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_platform_interface",
-        "sha256": "57cbf196c486bc2cf1f02b85784932c6094376284b3ad5779d1b1c6c6a816b80",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
-    "shared_preferences_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_web",
-        "sha256": "c49bd060261c9a3f0ff445892695d6212ff603ef3115edbb448509d407600019",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.3"
-    },
-    "shared_preferences_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_windows",
-        "sha256": "94ef0f72b2d71bc3e700e025db3710911bd51a71cefb65cc609dd0d9a982e3c1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
     "shelf": {
       "dependency": "transitive",
       "description": {
@@ -1512,11 +1422,11 @@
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
     "timing": {
       "dependency": "transitive",
@@ -1678,16 +1588,6 @@
       "source": "hosted",
       "version": "15.0.0"
     },
-    "volume_controller": {
-      "dependency": "transitive",
-      "description": {
-        "name": "volume_controller",
-        "sha256": "d75039e69c0d90e7810bfd47e3eedf29ff8543ea7a10392792e81f9bded7edf5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.4.0"
-    },
     "wakelock_plus": {
       "dependency": "transitive",
       "description": {
@@ -1821,6 +1721,6 @@
   },
   "sdks": {
     "dart": ">=3.8.0-0 <4.0.0",
-    "flutter": ">=3.35.7"
+    "flutter": ">=3.38.3"
   }
 }
