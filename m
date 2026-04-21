From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/57] android-studio: ANDROID_SDK_ROOT -> ANDROID_HOME
Date: Tue, 21 Apr 2026 08:55:28 +0000
Message-ID: <512029.patch.8faa94627a99@nixpkgs.nixlore.dev>
In-Reply-To: <512029@nixpkgs.nixlore.dev>
References: <512029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512029/commits/8faa94627a9995b4ae7b85e84fc441c78f3a29ab
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Export the old one for compatibility.
---
 .../editors/android-studio/common.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 7a3484140eba..32ec73d13008 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -253,21 +253,22 @@ let
         startScript =
           let
             hasAndroidSdk = androidSdk != null;
-            androidSdkRoot = lib.optionalString hasAndroidSdk "${androidSdk}/libexec/android-sdk";
+            androidHome = lib.optionalString hasAndroidSdk "${androidSdk}/libexec/android-sdk";
           in
           ''
             #!${runtimeShell}
             ${lib.optionalString hasAndroidSdk ''
               echo "=== nixpkgs Android Studio wrapper" >&2
 
-              # Default ANDROID_SDK_ROOT to the packaged one, if not provided.
-              ANDROID_SDK_ROOT="''${ANDROID_SDK_ROOT-${androidSdkRoot}}"
+              # Default ANDROID_HOME to the packaged one, if not provided.
+              ANDROID_HOME="''${ANDROID_HOME-${androidHome}}"
+
+              if [ -d "$ANDROID_HOME" ]; then
+                export ANDROID_HOME
+                echo "  - ANDROID_HOME=$ANDROID_HOME" >&2
 
-              if [ -d "$ANDROID_SDK_ROOT" ]; then
-                export ANDROID_SDK_ROOT
                 # Legacy compatibility.
-                export ANDROID_HOME="$ANDROID_SDK_ROOT"
-                echo "  - ANDROID_SDK_ROOT=$ANDROID_SDK_ROOT" >&2
+                export ANDROID_SDK_ROOT="$ANDROID_HOME"
 
                 # See if we can export ANDROID_NDK_ROOT too.
                 ANDROID_NDK_ROOT="$ANDROID_SDK_ROOT/ndk-bundle"
@@ -282,8 +283,8 @@ let
                   unset ANDROID_NDK_ROOT
                 fi
               else
-                unset ANDROID_SDK_ROOT
                 unset ANDROID_HOME
+                unset ANDROID_SDK_ROOT
               fi
             ''}
             exec ${lib.getExe fhsEnv} ${lib.getExe androidStudio} "$@"
