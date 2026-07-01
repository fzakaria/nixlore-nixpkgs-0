From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] systems: add wasip2
Date: Wed, 01 Jul 2026 13:50:47 +0000
Message-ID: <537438.patch.9a3ef468456c@nixpkgs.nixlore.dev>
In-Reply-To: <537438@nixpkgs.nixlore.dev>
References: <537438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537438/commits/9a3ef468456c830fef00e6e47f466743afc5f993
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasi P2 is different enough to Wasi P1 to warrant being treated entirely
separately, rather than as two minor variants of the same thing. P3 will
likewise want to be a different target.

I've chosen to have isWasi be true for both Wasi P1 and Wasi P2 to try
and avoid disturbing working-ish code, some of which is in Nixpkgs. It
is possible in principle to have code that just cares about being in
Wasi at all and not between P1 and P2, but that may not be the common
case; I expect a lot of things aren't actually ready for Wasi P2 and
will need adjustment, but that'll be a fun adventure for whoever tries
out those code paths!
---
 lib/systems/default.nix                         |  7 ++++++-
 lib/systems/doubles.nix                         |  2 ++
 lib/systems/examples.nix                        |  6 ++++++
 lib/systems/inspect.nix                         |  4 ++++
 lib/systems/parse.nix                           |  4 ++++
 pkgs/build-support/bintools-wrapper/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                 | 12 ++++++++++++
 7 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 273c07a0a8f9..8b36786a7909 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -200,7 +200,9 @@ let
         # independently, so we are just doing `linker` and keeping `useLLVM` for
         # now.
         linker =
-          if final.useLLVM or false then
+          if final.isWasiP2 then
+            "wasm-component-ld"
+          else if final.useLLVM or false then
             "lld"
           else if final.isDarwin then
             "cctools"
@@ -246,6 +248,7 @@ let
               freebsd = "FreeBSD";
               openbsd = "OpenBSD";
               wasip1 = "WasiP1";
+              wasip2 = "WasiP2";
               redox = "Redox";
               genode = "Genode";
             }
@@ -532,6 +535,8 @@ let
               inferred =
                 if final.isWasiP1 then
                   "${cpu_}-wasip1"
+                else if final.isWasiP2 then
+                  "${cpu_}-wasip2"
                 else
                   "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi_}"}";
             in
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 5b3bf2630b6d..b47c07b2140d 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -114,6 +114,8 @@ let
     # WASI
     "wasm64-wasip1"
     "wasm32-wasip1"
+    "wasm64-wasip2"
+    "wasm32-wasip2"
 
     # Windows
     "aarch64-windows"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index d0eac0eb030a..168235dbaed4 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -454,6 +454,12 @@ rec {
     useLLVM = true;
   };
 
+  wasm32-wasip2 = {
+    # LLVM exclusively uses this spelling (i.e., without the 'unknown') when it adds the platform prefix to tools when it searches for them. TODO: this is from getting wasilibc to build; am I sure that I'm not just setting TARGET_TRIPLE inappropriately there?
+    config = "wasm32-wasip2";
+    useLLVM = true;
+  };
+
   wasm32-unknown-none = {
     config = "wasm32-unknown-none";
     rust.rustcTarget = "wasm32-unknown-unknown";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 627d7e1ad38c..c244622945ae 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -394,10 +394,14 @@ rec {
     };
     isWasi = [
       { kernel = kernels.wasip1; }
+      { kernel = kernels.wasip2; }
     ];
     isWasiP1 = {
       kernel = kernels.wasip1;
     };
+    isWasiP2 = {
+      kernel = kernels.wasip2;
+    };
     isRedox = {
       kernel = kernels.redox;
     };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 1cd608d7c760..656bee31ded0 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -605,6 +605,10 @@ rec {
         execFormat = wasm;
         families = { };
       };
+      wasip2 = {
+        execFormat = wasm;
+        families = { };
+      };
       redox = {
         execFormat = elf;
         families = { };
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 1a9ce996c0dd..89116bf80651 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -254,6 +254,16 @@ stdenvNoCC.mkDerivation {
     fi
   ''
 
+  # TODO: just add wasm-component-ld and wasm-ld to the list of things to symlink below; this is being done this way (i.e., conditionalised on target platform) to avoid rebuilding stdenv for the host!
+  + optionalString (targetPlatform.linker == "wasm-component-ld") ''
+    ln -s ${lib.getExe' bintools "${targetPrefix}wasm-component-ld"} $out/bin/${targetPrefix}wasm-component-ld
+    ln -s ${lib.getExe' bintools "${targetPrefix}wasm-ld"} $out/bin/${targetPrefix}wasm-ld
+    # rustc doesn't look for a prefixed wasm-component-ld, only the bare form. TODO: should something be done about this?
+    ln -s ${lib.getExe' bintools "${targetPrefix}wasm-component-ld"} $out/bin/wasm-component-ld
+    # ...and wasm-component-ld, when invoked without --wasm-ld-path, only looks for a bare wasm-ld. (Clang invokes it with --wasm-ld-path, but rustc doesn't.)
+    ln -s ${lib.getExe' bintools "${targetPrefix}wasm-ld"} $out/bin/wasm-ld
+  ''
+
   # Create symlinks for rest of the binaries.
   + ''
     for binary in objdump objcopy size strings as ar nm gprof dwp c++filt addr2line \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43d8564f9e2a..e39c64e082f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4941,6 +4941,18 @@ with pkgs;
     in
     if linker == "lld" then
       llvmPackages.bintools-unwrapped
+    else if linker == "wasm-component-ld" then
+      symlinkJoin {
+        name = "wasi-bintools-unwrapped";
+        paths = [
+          llvmPackages.bintools-unwrapped
+          (runCommand "target-prefix-wasm-component-ld" {} ''
+            mkdir -p $out/bin
+            # For the time being, wasip2 is exclusively a cross target
+            ln -s ${lib.getExe wasm-component-ld} $out/bin/${stdenv.targetPlatform.config}-wasm-component-ld
+          '')
+        ];
+      }
     else if linker == "cctools" then
       darwin.binutils-unwrapped
     else if linker == "bfd" then
