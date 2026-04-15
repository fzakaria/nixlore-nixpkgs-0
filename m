From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems: add HPPA (PA-RISC) cross-compilation target
Date: Wed, 15 Apr 2026 03:18:53 +0000
Message-ID: <510161.patch.6ac43755547f@nixpkgs.nixlore.dev>
In-Reply-To: <510161@nixpkgs.nixlore.dev>
References: <510161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510161/commits/6ac43755547fadb484ddde6f67024042cbac7dc7
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 lib/platforms/generate.nix                      | 2 ++
 lib/platforms/generated.json                    | 8 ++++++++
 lib/systems/default.nix                         | 2 ++
 lib/systems/examples.nix                        | 4 ++++
 lib/systems/inspect.nix                         | 5 +++++
 lib/systems/parse.nix                           | 6 ++++++
 pkgs/build-support/bintools-wrapper/default.nix | 2 ++
 7 files changed, 29 insertions(+)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index b4a95441c39e..ce33ef15953b 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -48,6 +48,7 @@ let
     "armv7l-linux"
     "i686-linux"
     "loongarch64-linux"
+    "hppa-linux"
     "m68k-linux"
     "sh4-linux"
     "microblaze-linux"
@@ -166,6 +167,7 @@ in
   m68k = filterDoubles predicates.isM68k;
   arc = filterDoubles predicates.isArc;
   sh4 = filterDoubles predicates.isSh4;
+  hppa = filterDoubles predicates.isHppa;
   s390 = filterDoubles predicates.isS390;
   s390x = filterDoubles predicates.isS390x;
   loongarch64 = filterDoubles predicates.isLoongArch64;
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index fdd1007f1a89..312ef7c9c2d4 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -53,6 +53,7 @@
     "armv7l-linux",
     "i686-linux",
     "loongarch64-linux",
+    "hppa-linux",
     "m68k-linux",
     "sh4-linux",
     "microblaze-linux",
@@ -135,6 +136,7 @@
     "armv7l-netbsd"
   ],
   "bigEndian": [
+    "hppa-linux",
     "m68k-linux",
     "microblaze-linux",
     "mips-linux",
@@ -203,6 +205,7 @@
     "arc-linux",
     "i686-linux",
     "loongarch64-linux",
+    "hppa-linux",
     "m68k-linux",
     "sh4-linux",
     "microblaze-linux",
@@ -223,6 +226,9 @@
     "armv7l-linux",
     "powerpc64-linux"
   ],
+  "hppa": [
+    "hppa-linux"
+  ],
   "i686": [
     "i686-cygwin",
     "i686-freebsd",
@@ -249,6 +255,7 @@
     "armv7l-linux",
     "i686-linux",
     "loongarch64-linux",
+    "hppa-linux",
     "m68k-linux",
     "sh4-linux",
     "microblaze-linux",
@@ -439,6 +446,7 @@
     "armv7l-linux",
     "i686-linux",
     "loongarch64-linux",
+    "hppa-linux",
     "m68k-linux",
     "sh4-linux",
     "microblaze-linux",
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d8e0fcba1d4a..a63132db845b 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -352,6 +352,8 @@ let
             "riscv"
           else if final.isSh4 then
             "sh"
+          else if final.isHppa then
+            "parisc"
           else if final.isS390 then
             "s390"
           else if final.isLoongArch64 then
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 727007bc13c7..fc7686d03dbf 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -229,6 +229,10 @@ rec {
     config = "arc-unknown-linux-gnu";
   };
 
+  hppa = {
+    config = "hppa-unknown-linux-gnu";
+  };
+
   sh4 = {
     config = "sh4-unknown-linux-gnu";
   };
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d5307dc7fa8d..ad540b6e3034 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -274,6 +274,11 @@ rec {
         family = "arc";
       };
     };
+    isHppa = {
+      cpu = {
+        family = "pa";
+      };
+    };
     isSh4 = {
       cpu = {
         family = "sh";
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0b0bfea69adb..29d58f81ba29 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -301,6 +301,12 @@ rec {
         family = "sh";
       };
 
+      hppa = {
+        bits = 32;
+        significantByte = bigEndian;
+        family = "pa";
+      };
+
       powerpc = {
         bits = 32;
         significantByte = bigEndian;
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..862057f04752 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -138,6 +138,8 @@ let
       "${sharedLibraryLoader}/lib/ld-linux*.so.3"
     else if targetPlatform.system == "aarch64-linux" then
       "${sharedLibraryLoader}/lib/ld-linux-aarch64.so.1"
+    else if targetPlatform.system == "hppa-linux" then
+      "${sharedLibraryLoader}/lib/ld.so.1"
     else if targetPlatform.system == "powerpc-linux" then
       "${sharedLibraryLoader}/lib/ld.so.1"
     else if targetPlatform.system == "s390-linux" then
