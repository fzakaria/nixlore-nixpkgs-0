From: "Shreyas Pals" <71091209+Shreyas-Pals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4c: fix build
Date: Fri, 17 Jul 2026 10:07:23 +0000
Message-ID: <542899.patch.4daaa144ca16@nixpkgs.nixlore.dev>
In-Reply-To: <542899@nixpkgs.nixlore.dev>
References: <542899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542899/commits/4daaa144ca16cd3fd107faa934dc6ff2e4e6a336
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the cstdint header required by GCC 15 and set the right environment
variables to fix the fontconfig error.
---
 pkgs/development/compilers/p4c/default.nix  | 13 +++++++++++++
 pkgs/development/compilers/p4c/gcc-15.patch | 12 ++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/compilers/p4c/gcc-15.patch

diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
index 2bb196df1263..b776737f0896 100644
--- a/pkgs/development/compilers/p4c/default.nix
+++ b/pkgs/development/compilers/p4c/default.nix
@@ -23,6 +23,8 @@
   enableP4Tests ? true,
   enableGTests ? true,
   enableMultithreading ? false,
+  makeFontsConf,
+  dejavu_fonts,
 }:
 let
   toCMakeBoolean = v: if v then "ON" else "OFF";
@@ -39,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ dejavu_fonts ];
+  };
+
   patches = [
     # Fix gcc-13 build:
     #   https://github.com/p4lang/p4c/pull/4084
@@ -47,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/p4lang/p4c/commit/6756816100b7c51e3bf717ec55114a8e8575ba1d.patch";
       hash = "sha256-wWM1qjgQCNMPdrhQF38jzFgODUsAcaHTajdbV7L3y8o=";
     })
+    ./gcc-15.patch
   ];
 
   postFetch = ''
@@ -54,6 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf control-plane/p4runtime
   '';
 
+  # Fixes fontconfig errors.
+  # Mentioned in https://discourse.nixos.org/t/fontconfig-error-no-writable-cache-directories/34447
+  preConfigure = ''
+    export XDG_CACHE_HOME="$TMPDIR/cache"
+  '';
+
   cmakeFlags = [
     "-DENABLE_BMV2=${toCMakeBoolean enableBMV2}"
     "-DENABLE_EBPF=${toCMakeBoolean enableBPF}"
diff --git a/pkgs/development/compilers/p4c/gcc-15.patch b/pkgs/development/compilers/p4c/gcc-15.patch
new file mode 100644
index 000000000000..b6ae7d4764a3
--- /dev/null
+++ b/pkgs/development/compilers/p4c/gcc-15.patch
@@ -0,0 +1,12 @@
+diff --git a/lib/log.cpp b/lib/log.cpp
+index c85962822..7b1bc1ae7 100644
+--- a/lib/log.cpp
++++ b/lib/log.cpp
+@@ -22,6 +22,7 @@ limitations under the License.
+ #define NOGC_ARGS
+ #endif /* HAVE_LIBGC */
+ 
++#include <cstdint>
+ #include <cstring>
+ #include <fstream>  // IWYU pragma: keep
+ #include <iomanip>
