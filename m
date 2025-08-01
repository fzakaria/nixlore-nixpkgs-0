From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: Add MinGW tuples
Date: Fri, 01 Aug 2025 18:19:34 +0000
Message-ID: <430184.patch.2c2588b1c204@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184/commits/2c2588b1c204c9da8effa550dad265fef15b856b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix | 5 +++++
 lib/systems/parse.nix   | 8 ++++++++
 2 files changed, 13 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 90f67b3916fb..9d37293cdc8c 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -108,6 +108,9 @@ let
     "aarch64-windows"
     "x86_64-windows"
     "i686-windows"
+    "x86_64-mingw"
+    "i686-mingw"
+    "aarch64-mingw"
   ];
 
   allParsed = map parse.mkSystemFromString all;
@@ -187,6 +190,8 @@ in
   wasi = filterDoubles predicates.isWasi;
   redox = filterDoubles predicates.isRedox;
   windows = filterDoubles predicates.isWindows;
+  mingw = filterDoubles predicates.isMinGW;
+  msvc = filterDoubles predicates.isMsvc;
   genode = filterDoubles predicates.isGenode;
 
   embedded = filterDoubles predicates.isNone;
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0dfd91b7bb76..da6f5fff1d7b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -798,6 +798,12 @@ rec {
             kernel = "windows";
             abi = "msvc";
           }
+        else if elemAt l 1 == "mingw" then
+          {
+            cpu = elemAt l 0;
+            kernel = "windows";
+            abi = "gnu";
+          }
         else if (elemAt l 1) == "elf" then
           {
             cpu = elemAt l 0;
@@ -935,6 +941,8 @@ rec {
     }:
     if abi == abis.cygnus then
       "${cpu.name}-cygwin"
+    else if kernel == kernels.windows && abi == abis.gnu then
+      "${cpu.name}-mingw"
     else if kernel.families ? darwin then
       "${cpu.name}-darwin"
     else
