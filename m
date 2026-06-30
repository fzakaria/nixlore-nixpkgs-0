From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: add xtensa-{esp,none}-elf
Date: Tue, 30 Jun 2026 19:23:17 +0000
Message-ID: <537158.patch.c0f17718adab@nixpkgs.nixlore.dev>
In-Reply-To: <537158@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158/commits/c0f17718adab8c4a02668d772d1fcab1a49300d4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: DeepSeek V4 Flash
---
 lib/platforms/generate.nix   |  2 ++
 lib/platforms/generated.json |  8 +++++++-
 lib/systems/examples.nix     | 10 ++++++++++
 lib/systems/inspect.nix      |  5 +++++
 lib/systems/parse.nix        | 17 ++++++++++++++++-
 5 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index edc87b930932..b84d5c8f2975 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -103,6 +103,7 @@ let
     "s390x-none"
     "vc4-none"
     "x86_64-none"
+    "xtensa-none"
 
     # OpenBSD
     "i686-openbsd"
@@ -168,6 +169,7 @@ in
   s390 = filterDoubles predicates.isS390;
   s390x = filterDoubles predicates.isS390x;
   loongarch64 = filterDoubles predicates.isLoongArch64;
+  xtensa = filterDoubles predicates.isXtensa;
   js = filterDoubles predicates.isJavaScript;
 
   bigEndian = filterDoubles predicates.isBigEndian;
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index 2e03f75c1f35..2bd7147bf945 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -100,6 +100,7 @@
     "s390x-none",
     "vc4-none",
     "x86_64-none",
+    "xtensa-none",
     "i686-openbsd",
     "x86_64-openbsd",
     "x86_64-redox",
@@ -182,7 +183,8 @@
     "s390-none",
     "s390x-none",
     "vc4-none",
-    "x86_64-none"
+    "x86_64-none",
+    "xtensa-none"
   ],
   "freebsd": [
     "i686-freebsd",
@@ -311,6 +313,7 @@
     "rx-none",
     "vc4-none",
     "x86_64-none",
+    "xtensa-none",
     "i686-openbsd",
     "x86_64-openbsd",
     "x86_64-redox",
@@ -510,5 +513,8 @@
     "x86_64-redox",
     "x86_64-windows",
     "x86_64-uefi"
+  ],
+  "xtensa": [
+    "xtensa-none"
   ]
 }
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1e6b56c90211..e93d349dc07d 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -221,6 +221,16 @@ rec {
     config = "or1k-elf";
   };
 
+  xtensa-esp-elf = {
+    config = "xtensa-esp-elf";
+    libc = "picolibc";
+  };
+
+  xtensa-none-elf = {
+    config = "xtensa-none-elf";
+    libc = "picolibc";
+  };
+
   m68k = {
     config = "m68k-unknown-linux-gnu";
   };
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9455828b2f9f..20d4904fc8bd 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -294,6 +294,11 @@ rec {
     isJavaScript = {
       cpu = cpuTypes.javascript;
     };
+    isXtensa = {
+      cpu = {
+        family = "xtensa";
+      };
+    };
 
     is32bit = {
       cpu = {
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 39539142cb8c..9e9764784203 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -347,6 +347,12 @@ rec {
         family = "sparc";
       };
 
+      xtensa = {
+        bits = 32;
+        significantByte = littleEndian;
+        family = "xtensa";
+      };
+
       wasm32 = {
         bits = 32;
         significantByte = littleEndian;
@@ -500,6 +506,7 @@ rec {
     apple = { };
     pc = { };
     knuth = { };
+    esp = { };
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
     w64 = { };
@@ -859,8 +866,16 @@ rec {
           secondComponent = elemAt l 1;
           thirdComponent = elemAt l 2;
         in
+        # cpu-vendor-abi
+        if secondComponent == "esp" then
+          {
+            cpu = head l;
+            vendor = secondComponent;
+            kernel = "none";
+            abi = thirdComponent;
+          }
         # cpu-kernel-environment
-        if secondComponent == "linux" || elem thirdComponent linuxComponents then
+        else if secondComponent == "linux" || elem thirdComponent linuxComponents then
           {
             cpu = head l;
             kernel = secondComponent;
