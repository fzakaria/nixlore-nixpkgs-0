From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fladder: 0.10.3 -> 0.11.0
Date: Sun, 30 Aug 2026 17:42:21 +0000
Message-ID: <558118.patch.950673c912af@nixpkgs.nixlore.dev>
In-Reply-To: <558118@nixpkgs.nixlore.dev>
References: <558118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558118/commits/950673c912afcb43274e74619126cd41f4b12bfe
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/git-hashes.json   | 17 ++++++------
 pkgs/by-name/fl/fladder/package.nix       | 15 ++++++-----
 pkgs/by-name/fl/fladder/pubspec.lock.json | 33 +++++++++++++++--------
 pkgs/by-name/fl/fladder/update.sh         |  7 +++++
 4 files changed, 46 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/git-hashes.json b/pkgs/by-name/fl/fladder/git-hashes.json
index dd101c41ff60..16b6cd26638f 100644
--- a/pkgs/by-name/fl/fladder/git-hashes.json
+++ b/pkgs/by-name/fl/fladder/git-hashes.json
@@ -1,10 +1,11 @@
 {
-  "media_kit": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_android_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_ios_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_linux": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_macos_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_windows_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8="
+  "media_kit": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_android_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_ios_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_linux": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_macos_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_windows_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "pip": "sha256-u6Yl5ejxAuVuFMO0XXYjLVC4iYx6PBJyctNVedFr42E="
 }
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 60b60a7ee6a7..58861958c3a4 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -24,13 +24,13 @@ let
   flutter = flutter335;
   sourceBuild = flutter.buildFlutterApplication (finalAttrs: {
     pname = "fladder";
-    version = "0.10.3";
+    version = "0.11.0";
 
     src = fetchFromGitHub {
       owner = "DonutWare";
       repo = "Fladder";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-0eFHylRi2UVaKRG7K3tDZVscgoiL5xFrtFhZiJxj4Mk=";
+      hash = "sha256-oE1nlKH//FFVuOXGByX8cL+q6TA29VPJuoKoz2HLO8g=";
     };
 
     inherit targetFlutterPlatform;
@@ -74,9 +74,9 @@ let
         name = "fladder";
         desktopName = "Fladder";
         genericName = "Jellyfin Client";
-        exec = "Fladder";
+        exec = "fladder";
         icon = "fladder";
-        comment = "Simple Jellyfin Frontend built on top of Flutter";
+        comment = "Cross-platform Jellyfin client built on top of Flutter";
         categories = [
           "AudioVideo"
           "Video"
@@ -88,7 +88,7 @@ let
     passthru.updateScript = ./update.sh;
 
     meta = {
-      description = "Simple Jellyfin Frontend built on top of Flutter";
+      description = "Cross-platform Jellyfin client built on top of Flutter";
       homepage = "https://github.com/DonutWare/Fladder";
       downloadPage = "https://github.com/DonutWare/Fladder/releases";
       license = lib.licenses.gpl3Only;
@@ -96,7 +96,7 @@ let
         ratcornu
         schembriaiden
       ];
-      mainProgram = "Fladder";
+      mainProgram = "fladder";
     };
   });
 
@@ -106,7 +106,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/DonutWare/Fladder/releases/download/v${sourceBuild.version}/Fladder-macOS-${sourceBuild.version}.dmg";
-      hash = "sha256-Vnz0jtmDptcrehE7DrgyTzFJJopirsLaO+lu1V/Xd+o=";
+      hash = "sha256-fl73LdAo0E1qcyE2QCQszAbstcMjWLrp6v1LYK+nPCk=";
     };
 
     nativeBuildInputs = [
@@ -127,6 +127,7 @@ let
     '';
 
     meta = sourceBuild.meta // {
+      mainProgram = "Fladder";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       platforms = lib.platforms.darwin;
     };
diff --git a/pkgs/by-name/fl/fladder/pubspec.lock.json b/pkgs/by-name/fl/fladder/pubspec.lock.json
index 272ea5e91c8f..52f11492d606 100644
--- a/pkgs/by-name/fl/fladder/pubspec.lock.json
+++ b/pkgs/by-name/fl/fladder/pubspec.lock.json
@@ -121,14 +121,14 @@
       "version": "0.1.4"
     },
     "audio_session": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "audio_session",
-        "sha256": "8f96a7fecbb718cb093070f868b4cdcb8a9b1053dce342ff8ab2fde10eb9afb7",
+        "sha256": "f9e7711a0e24ca8b40f5d7ac374c3c6e55016f3157912badd18199cdbbca5c4d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.4"
     },
     "auto_route": {
       "dependency": "direct main",
@@ -1589,7 +1589,7 @@
       "description": {
         "path": "media_kit",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1600,7 +1600,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1611,7 +1611,7 @@
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1622,7 +1622,7 @@
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1633,7 +1633,7 @@
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1644,7 +1644,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1655,7 +1655,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1666,7 +1666,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1942,6 +1942,17 @@
       "source": "hosted",
       "version": "26.1.0"
     },
+    "pip": {
+      "dependency": "direct main",
+      "description": {
+        "path": ".",
+        "ref": "0.0.3.1",
+        "resolved-ref": "3eaa141d09dbd7fca995bf6c535c055aa173dba8",
+        "url": "https://github.com/DonutWare/pip.git"
+      },
+      "source": "git",
+      "version": "0.0.3"
+    },
     "platform": {
       "dependency": "transitive",
       "description": {
diff --git a/pkgs/by-name/fl/fladder/update.sh b/pkgs/by-name/fl/fladder/update.sh
index 99db6d75c69e..e01f39ce6337 100755
--- a/pkgs/by-name/fl/fladder/update.sh
+++ b/pkgs/by-name/fl/fladder/update.sh
@@ -24,6 +24,13 @@ fi
 
 nix-update --version="$latestVersion" fladder
 
+darwinHash=$(
+    nix store prefetch-file --json \
+        "https://github.com/DonutWare/Fladder/releases/download/v${latestVersion}/Fladder-macOS-${latestVersion}.dmg" |
+        jq --raw-output .hash
+)
+update-source-version fladder "$latestVersion" "$darwinHash" --system=aarch64-darwin --ignore-same-version
+
 curl --fail --silent "https://raw.githubusercontent.com/DonutWare/Fladder/v${latestVersion}/pubspec.lock" | yq eval --output-format=json --prettyPrint >"$PACKAGE_DIR"/pubspec.lock.json
 
 $(nix eval --file "$NIXPKGS_DIR" dart.fetchGitHashesScript) --input "$PACKAGE_DIR"/pubspec.lock.json --output "$PACKAGE_DIR"/git-hashes.json
