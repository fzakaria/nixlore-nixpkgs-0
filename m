From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib/systems: Add gnux32, muslx32, isX32
Date: Sat, 20 Jun 2026 14:27:15 +0000
Message-ID: <533626.patch.cfeae8b0435d@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/cfeae8b0435d5f25f35a636aaec4c168512a8eef
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add parsing support for gnux32 and musl32, basic information, and a
predicate isX32.

X32 is an ILP32 ABI for x86_64. The glibc and musl are known as gnux32
and muslx32, respectively.
---
 lib/systems/default.nix                         | 8 +++++++-
 lib/systems/doubles.nix                         | 4 ++++
 lib/systems/inspect.nix                         | 7 +++++++
 lib/systems/parse.nix                           | 9 +++++++++
 pkgs/build-support/bintools-wrapper/default.nix | 2 ++
 5 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 05da6815ceba..ec6cb5b9e3a1 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -137,6 +137,7 @@ let
         canExecute =
           platform:
           final.isAndroid == platform.isAndroid
+          && final.isX32 == platform.isX32 # Not default enabled
           && parse.isCompatible final.parsed.cpu platform.parsed.cpu
           && final.parsed.kernel == platform.parsed.kernel
           && (
@@ -213,7 +214,12 @@ let
         # for this platform normally assume.
         libDir =
           if final.isLinux then
-            if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
+            if final.isX32 then
+              "libx32"
+            else if final.isx86_64 || final.isMips64 || final.isPower64 then
+              "lib64"
+            else
+              "lib"
           else
             null;
         extensions = {
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index e9fa908dfc88..f7b5433d9d5e 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -187,6 +187,10 @@ in
     ++ filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv2;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnux32;
     });
   illumos = filterDoubles predicates.isSunOS;
   linux = filterDoubles predicates.isLinux;
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 36a4036f210a..ef6cfcb1825a 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -53,6 +53,11 @@ rec {
         bits = 64;
       };
     };
+    isX32 = {
+      abi = {
+        abi = "x32";
+      };
+    };
     isPower = {
       cpu = {
         family = "power";
@@ -387,6 +392,7 @@ rec {
         gnueabihf
         gnuabielfv1
         gnuabielfv2
+        gnux32
       ];
     isMusl =
       with abis;
@@ -396,6 +402,7 @@ rec {
         musleabihf
         muslabin32
         muslabi64
+        muslx32
       ];
     isUClibc =
       with abis;
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 98db2595235f..45b9056826b0 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -728,6 +728,13 @@ rec {
       abi = "n32";
     };
 
+    gnux32 = {
+      abi = "x32";
+    };
+    muslx32 = {
+      abi = "x32";
+    };
+
     gnuabielfv2 = {
       abi = "elfv2";
     };
@@ -1001,11 +1008,13 @@ rec {
               gnuabi64 = abis.muslabi64;
               gnuabielfv2 = abis.musl;
               gnuabielfv1 = abis.musl;
+              gnux32 = abis.muslx32;
               # The following entries ensure that this function is idempotent.
               musleabi = abis.musleabi;
               musleabihf = abis.musleabihf;
               muslabin32 = abis.muslabin32;
               muslabi64 = abis.muslabi64;
+              muslx32 = abis.muslx32;
             }
             .${parsed.abi.name} or abis.musl;
         }
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 1a9ce996c0dd..511032563534 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -126,6 +126,8 @@ let
       "${sharedLibraryLoader}/libexec/ld.elf_so"
     else if targetPlatform.system == "i686-linux" then
       "${sharedLibraryLoader}/lib/ld-linux.so.2"
+    else if targetPlatform.isX32 then
+      "${sharedLibraryLoader}/lib/ld-linux-x32.so.2"
     else if targetPlatform.system == "x86_64-linux" then
       "${sharedLibraryLoader}/lib/ld-linux-x86-64.so.2"
     else if targetPlatform.system == "s390x-linux" then
