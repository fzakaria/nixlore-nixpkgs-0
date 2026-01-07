From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] lib/systems: add uefi support
Date: Wed, 07 Jan 2026 03:36:07 +0000
Message-ID: <477620.patch.902b07a0853b@nixpkgs.nixlore.dev>
In-Reply-To: <477620@nixpkgs.nixlore.dev>
References: <477620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477620/commits/902b07a0853b7abcbcce444ba509bd656aba6c3f
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I51ce15449fc83f0ff39277d7cde7b34a6a6a6964
---
 lib/systems/doubles.nix  |  6 ++++++
 lib/systems/examples.nix | 25 +++++++++++++++++++++++++
 lib/systems/inspect.nix  |  4 ++++
 lib/systems/parse.nix    |  5 +++++
 lib/tests/systems.nix    |  3 +++
 5 files changed, 43 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 4c80300b01c4..9b1d68c12ecd 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -109,6 +109,11 @@ let
     "aarch64-windows"
     "x86_64-windows"
     "i686-windows"
+
+    # UEFI
+    "aarch64-uefi"
+    "x86_64-uefi"
+    "i686-uefi"
   ];
 
   allParsed = map parse.mkSystemFromString all;
@@ -189,6 +194,7 @@ in
   redox = filterDoubles predicates.isRedox;
   windows = filterDoubles predicates.isWindows;
   genode = filterDoubles predicates.isGenode;
+  uefi = filterDoubles predicates.isUefi;
 
   embedded = filterDoubles predicates.isNone;
 }
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index d05c05910523..d4313433661f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -337,6 +337,31 @@ rec {
     platform = { };
   };
 
+  #
+  # UEFI
+  #
+
+  x86_64-unknown-uefi = {
+    config = "x86_64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+  i686-unknown-uefi = {
+    config = "i686-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+  aarch64-unknown-uefi = {
+    config = "aarch64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
   #
   # Windows
   #
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 0a8e1ac8e702..c5f328b0eaaa 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -431,6 +431,10 @@ rec {
       }
     ];
 
+    isUefi = [
+      { kernel = kernels.uefi; }
+    ];
+
     isElf = {
       kernel.execFormat = execFormats.elf;
     };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 86f8c169d901..7774c16500d9 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -634,6 +634,10 @@ rec {
         execFormat = unknown;
         families = { };
       };
+      uefi = {
+        execFormat = pe;
+        families = { };
+      };
     }
     // {
       # aliases
@@ -849,6 +853,7 @@ rec {
             "mmixware"
             "ghcjs"
             "mingw32"
+            "uefi"
           ]
           || hasPrefix "freebsd" (elemAt l 2)
           || hasPrefix "netbsd" (elemAt l 2)
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 872523d47b4a..a0917416ba00 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -55,6 +55,7 @@ lib.runTests (
       ++ js
       ++ genode
       ++ redox
+      ++ uefi
     );
 
     testarm = mseteq arm [
@@ -83,6 +84,7 @@ lib.runTests (
       "i686-cygwin"
       "i686-windows"
       "i686-none"
+      "i686-uefi"
     ];
     testmips = mseteq mips [
       "mips-none"
@@ -136,6 +138,7 @@ lib.runTests (
       "x86_64-solaris"
       "x86_64-windows"
       "x86_64-none"
+      "x86_64-uefi"
     ];
 
     testcygwin = mseteq cygwin [
