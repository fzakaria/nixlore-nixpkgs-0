From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] jetbrains.jdk: Remove JDK from rpath reference and fix homePath for jdk-no-jcef
Date: Wed, 25 Nov 2026 13:10:31 +0000
Message-ID: <593057.patch.64e3aba1b267@nixpkgs.nixlore.dev>
In-Reply-To: <593057@nixpkgs.nixlore.dev>
References: <593057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593057/commits/64e3aba1b26749625468b28827514440aa3f442e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9389058cfa2c92d14ebc588fa4d8342807fa5a0d)
---
 pkgs/development/compilers/jetbrains-jdk/21.nix      |  1 -
 pkgs/development/compilers/jetbrains-jdk/common.nix  | 11 ++++-------
 pkgs/development/compilers/jetbrains-jdk/default.nix |  1 -
 3 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/21.nix b/pkgs/development/compilers/jetbrains-jdk/21.nix
index 821202d6da21..55a2b5ee4d19 100644
--- a/pkgs/development/compilers/jetbrains-jdk/21.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/21.nix
@@ -21,6 +21,5 @@ callPackage ./common.nix
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
     sourceDateEpoch = 1765114563;
     srcHash = "sha256-Qmffu7p6frBoH2Zh+EiqvEoMNNBE79qfkgLSC3+XuI0=";
-    homePath = "${jetbrains.jdk-21}/lib/openjdk";
     jcefPackage = jetbrains.jcef-21;
   }
diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index 95d5908fd212..930948a59323 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -37,7 +37,6 @@
   build,
   sourceDateEpoch,
   srcHash,
-  homePath,
   jcefPackage ? null,
   extraBuildPhase ? "",
   vendorVersionString ? null,
@@ -192,13 +191,15 @@ jdk.overrideAttrs (oldAttrs: {
       if [ "$output" = debug ]; then continue; fi
       LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \+ | sort -u | tr '\n' ':'):$LIBDIRS"
     done
-    # Add the local library paths to remove dependencies on the bootstrap
+    # Add the local library paths and drop rpath entries pointing at the
+    # boot JDK
     for output in ${lib.concatStringsSep " " oldAttrs.outputs}; do
       if [ "$output" = debug ]; then continue; fi
       OUTPUTDIR=$(eval echo \$$output)
       BINLIBS=$(find $OUTPUTDIR/bin/ -type f; find $OUTPUTDIR -name \*.so\*)
       echo "$BINLIBS" | while read i; do
-        patchelf --set-rpath "$LIBDIRS:$(patchelf --print-rpath "$i")" "$i" || true
+        OLD_RPATH="$(patchelf --print-rpath "$i" 2>/dev/null | tr ':' '\n' | grep -v "^${jdk}" | tr '\n' ':')" || true
+        patchelf --set-rpath "$LIBDIRS:''${OLD_RPATH%:}" "$i" || true
       done
     done
   '';
@@ -239,8 +240,4 @@ jdk.overrideAttrs (oldAttrs: {
 
     broken = stdenv.hostPlatform.isDarwin;
   };
-
-  passthru = oldAttrs.passthru // {
-    home = homePath;
-  };
 })
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 0bd358489aa9..3ac13b17a69e 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -40,7 +40,6 @@ callPackage ./common.nix
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
     sourceDateEpoch = 1780959777;
     srcHash = "sha256-N+7D++Cxu0RGWChEWW8gtNz7E2I8qM2AFbXv4luAXto=";
-    homePath = "${jetbrains.jdk}/lib/openjdk";
     jcefPackage = jetbrains.jcef;
     extraBuildPhase = ''
       cp -r ${gtk-protocols.out} gtk-shell.xml
