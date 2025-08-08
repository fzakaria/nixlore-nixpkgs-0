From: "Alex Lyon" <dev@arct.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: allow extraMakeFlags to have arguments with spaces
Date: Fri, 08 Aug 2025 09:19:23 +0000
Message-ID: <431961.patch.b81629f41808@nixpkgs.nixlore.dev>
In-Reply-To: <431961@nixpkgs.nixlore.dev>
References: <431961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431961/commits/b81629f418081e89507da45d98ebfe2f1fe6673b
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix       | 10 +++++-----
 pkgs/os-specific/linux/kernel/manual-config.nix | 12 ++++++++----
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index de7521eeeaa5..837244073608 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -201,11 +201,9 @@ let
         kernelBaseConfig =
           if defconfig != null then defconfig else stdenv.hostPlatform.linux-kernel.baseConfig;
 
-        makeFlags =
-          lib.optionals (
-            stdenv.hostPlatform.linux-kernel ? makeFlags
-          ) stdenv.hostPlatform.linux-kernel.makeFlags
-          ++ extraMakeFlags;
+        makeFlags = lib.optionals (
+          stdenv.hostPlatform.linux-kernel ? makeFlags
+        ) stdenv.hostPlatform.linux-kernel.makeFlags;
 
         postPatch = kernel.postPatch + ''
           # Patch kconfig to print "###" after every question so that
@@ -217,6 +215,8 @@ let
 
         inherit (kernel) src patches;
 
+        preConfigure = lib.concatStringsSep "\n" (map (flag: "makeFlagsArray+=(${flag})") extraMakeFlags);
+
         buildPhase = ''
           export buildRoot="''${buildRoot:-build}"
 
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c0c6713fc346..ae53e8078ffe 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -290,9 +290,13 @@ lib.makeOverridable (
           unset src
         '';
 
+        preConfigure = lib.concatStringsSep "\n" (map (flag: "makeFlagsArray+=(${flag})") extraMakeFlags);
+
         configurePhase = ''
           runHook preConfigure
 
+          # makeFlagsArray+=($extraMakeFlags)
+
           mkdir build
           export buildRoot="$(pwd)/build"
 
@@ -321,6 +325,8 @@ lib.makeOverridable (
           cd $buildRoot
         '';
 
+        preBuild = lib.concatStringsSep "\n" (map (flag: "buildFlagsArray+=(${flag})") extraMakeFlags);
+
         buildFlags = [
           "KBUILD_BUILD_VERSION=1-NixOS"
           kernelConf.target
@@ -330,8 +336,7 @@ lib.makeOverridable (
         ++ optionals buildDTBs [
           "dtbs"
           "DTC_FLAGS=-@"
-        ]
-        ++ extraMakeFlags;
+        ];
 
         installFlags = [
           "INSTALL_PATH=$(out)"
@@ -543,8 +548,7 @@ lib.makeOverridable (
       # https://github.com/NixOS/nixpkgs/issues/321667
       "LD=${stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ld"
     ]
-    ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [ ])
-    ++ extraMakeFlags;
+    ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [ ]);
   in
 
   stdenv.mkDerivation (
