From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-unpinner: init at 0-unstable-2025-10-30
Date: Wed, 03 Dec 2025 17:19:02 +0000
Message-ID: <467508.c3607940056@nixpkgs.nixlore.dev>
In-Reply-To: <467508@nixpkgs.nixlore.dev>
References: <467508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467508#issuecomment-3607940056
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shipped binary files in the vendor folder should be replaced by a link to the nixpkgs package
```patch
diff --git a/pkgs/by-name/an/android-unpinner/package.nix b/pkgs/by-name/an/android-unpinner/package.nix
index 300fc2fcaf23..615d4c53e13e 100644
--- a/pkgs/by-name/an/android-unpinner/package.nix
+++ b/pkgs/by-name/an/android-unpinner/package.nix
@@ -2,9 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  autoPatchelfHook,
+  android-tools,
+  androidenv,
+  frida-tools,
+  libfrida-core,
+  aapt,
+  apksigner
 }:
 let
   inherit (python3Packages) buildPythonApplication hatchling rich-click;
+  buildToolsVersion = "33.0.2";
+  androidComposition = androidenv.composeAndroidPackages {
+    buildToolsVersions = [ buildToolsVersion ];
+  };
 in
 buildPythonApplication {
   pname = "android-unpinner";
@@ -20,7 +31,21 @@ buildPythonApplication {
 
   build-system = [ hatchling ];
 
-  dependencies = [ rich-click ];
+  preBuild = ''
+    ln -sf ${lib.getExe apksigner} android_unpinner/vendor/build_tools/linux/apksigner
+    ln -sf ${lib.getExe' aapt "aapt2"} android_unpinner/vendor/build_tools/linux/aapt2
+    ln -sf ${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/zipalign android_unpinner/vendor/build_tools/linux/zipalign
+    ln -sf ${lib.getExe' android-tools "adb"} android_unpinner/vendor/platform_tools/linux/adb
+  '';
+
+  dependencies = [
+    rich-click
+
+    # https://github.com/mitmproxy/android-unpinner/tree/main/android_unpinner/vendor
+    frida-tools
+    libfrida-core
+    #androidenv.androidPkgs.ndk-bundle
+  ];
 
   # https://github.com/NixOS/nixpkgs/pull/442819
   pythonRelaxDeps = [ "rich-click" ];
```
