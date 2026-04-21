From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] lib/systems: add aarch64-apple-ios-simulator
Date: Tue, 21 Apr 2026 14:27:23 +0000
Message-ID: <512100.patch.d528a4bc8525@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/d528a4bc852554c669216b2a1e777a3427d925b4
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New simulator ABI with isiOSSimulator predicate; darwinPlatform,
xcodePlatform, and rust target inference; refreshed iphone64 examples.
---
 lib/systems/default.nix  | 17 +++++++++++++++++
 lib/systems/examples.nix | 12 ++++--------
 lib/systems/inspect.nix  |  4 ++++
 lib/systems/parse.nix    |  2 ++
 4 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 5b37eb20a874..a4999a94803c 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -259,6 +259,7 @@ let
               windows = "Windows";
               cygwin = "CYGWIN_NT";
               darwin = "Darwin";
+              ios = "Darwin";
               netbsd = "NetBSD";
               freebsd = "FreeBSD";
               openbsd = "OpenBSD";
@@ -405,10 +406,24 @@ let
         darwinPlatform =
           if final.isMacOS then
             "macos"
+          else if final.isiOSSimulator then
+            "ios-simulator"
           else if final.isiOS then
             "ios"
           else
             null;
+
+        xcodePlatform =
+          args.xcodePlatform or (
+            if final.isMacOS then
+              "MacOSX"
+            else if final.isiOSSimulator then
+              "iPhoneSimulator"
+            else if final.isiOS then
+              "iPhoneOS"
+            else
+              null
+          );
         # The canonical name for this attribute is darwinSdkVersion, but some
         # platforms define the old name "sdkVer".
         darwinSdkVersion = final.sdkVer or "14.4";
@@ -543,6 +558,8 @@ let
                 # TODO: Somehow ensure that Rust actually *uses* the correct ABI, and not just a libc-based default.
                 if (lib.strings.hasPrefix "powerpc" cpu.name) && (lib.strings.hasPrefix "gnuabielfv" abi.name) then
                   "gnu"
+                else if abi.name == "simulator" then
+                  "sim"
                 else
                   abi.name;
 
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 88207cb845c1..45df616fe9d4 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -293,21 +293,17 @@ rec {
 
   iphone64 = {
     config = "arm64-apple-ios";
-    # config = "aarch64-apple-darwin14";
     darwinSdkVersion = "14.3";
+    darwinMinVersion = "14";
     xcodeVer = "12.3";
-    xcodePlatform = "iPhoneOS";
-    useiOSPrebuilt = true;
+    # useiOSPrebuilt = true;
   };
 
   iphone64-simulator = {
-    config = "x86_64-apple-ios";
-    # config = "x86_64-apple-darwin14";
+    config = "aarch64-apple-ios-simulator";
     darwinSdkVersion = "14.3";
     xcodeVer = "12.3";
-    xcodePlatform = "iPhoneSimulator";
-    darwinPlatform = "ios-simulator";
-    useiOSPrebuilt = true;
+    # useiOSPrebuilt = true;
   };
 
   aarch64-darwin = {
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9455828b2f9f..ffb198da8bca 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -361,6 +361,10 @@ rec {
     isiOS = {
       kernel = kernels.ios;
     };
+    isiOSSimulator = {
+      kernel = kernels.ios;
+      abi = abis.simulator;
+    };
     isLinux = {
       kernel = kernels.linux;
     };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 39539142cb8c..b773687b4d0e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -755,6 +755,8 @@ rec {
     };
     uclibc = { };
 
+    simulator = { };
+
     unknown = { };
   };
 
