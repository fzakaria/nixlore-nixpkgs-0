From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] lib.systems: add mlibc as a libc option
Date: Sat, 19 Jul 2025 22:01:51 +0000
Message-ID: <426772.patch.9f0266408c78@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/9f0266408c78303f5170303c813224db178c782f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix         |  5 ++++-
 lib/systems/examples.nix        | 19 +++++++++++++++++++
 lib/systems/inspect.nix         |  3 +++
 lib/systems/parse.nix           |  2 ++
 pkgs/top-level/all-packages.nix |  2 ++
 5 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 2de5b6a858be..22fcdde1499a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -133,6 +133,8 @@ let
               "musl"
             else if final.isUClibc then
               "uclibc"
+            else if final.isMlibc then
+              "mlibc"
             else if final.isAndroid then
               "bionic"
             else if
@@ -241,7 +243,8 @@ let
             (
               isAndroid
               || isGnu
-              || isMusl # Linux (allows multiple libcs)
+              || isMusl
+              || isMlibc # Linux (allows multiple libcs)
               || isDarwin
               || isSunOS
               || isOpenBSD
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9f67c109c787..3b23926f0445 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -133,6 +133,10 @@ rec {
     config = "aarch64-unknown-linux-musl";
   };
 
+  aarch64-linux-mlibc = {
+    config = "aarch64-unknown-linux-mlibc";
+  };
+
   gnu64 = {
     config = "x86_64-unknown-linux-gnu";
   };
@@ -148,6 +152,13 @@ rec {
     config = "i686-unknown-linux-musl";
   };
 
+  x86_64-linux-mlibc = {
+    config = "x86_64-unknown-linux-mlibc";
+  };
+  i686-linux-mlibc = {
+    config = "i686-unknown-linux-mlibc";
+  };
+
   riscv64 = riscv "64";
   riscv32 = riscv "32";
 
@@ -155,6 +166,10 @@ rec {
     config = "riscv64-unknown-linux-musl";
   };
 
+  riscv64-linux-mlibc = {
+    config = "riscv64-unknown-linux-mlibc";
+  };
+
   riscv64-embedded = {
     config = "riscv64-none-elf";
     libc = "newlib";
@@ -187,6 +202,10 @@ rec {
     };
   };
 
+  loongarch64-linux-mlibc = lib.recursiveUpdate platforms.loongarch64-multiplatform {
+    config = "loongarch64-unknown-linux-mlibc";
+  };
+
   mmix = {
     config = "mmix-unknown-mmixware";
     libc = "newlib";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index efc02d79f9c8..dc85ca29ad8b 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -384,6 +384,9 @@ rec {
         muslabin32
         muslabi64
       ];
+    isMlibc = {
+      abi = abis.mlibc;
+    };
     isUClibc =
       with abis;
       map (a: { abi = a; }) [
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0dfd91b7bb76..abe806581288 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -732,6 +732,8 @@ rec {
     };
     musl = { };
 
+    mlibc = { };
+
     uclibceabi = {
       float = "soft";
     };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba8daafffe6d..e776fe97ca27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8141,6 +8141,8 @@ with pkgs;
       newlib-nano
     else if libc == "musl" then
       musl
+    else if libc == "mlibc" then
+      mlibc
     else if libc == "msvcrt" then
       windows.mingw_w64
     else if libc == "ucrt" then
