From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.13.0 -> 3.14.0
Date: Fri, 13 Nov 2026 03:01:31 +0000
Message-ID: <587485.patch.045672c3cb31@nixpkgs.nixlore.dev>
In-Reply-To: <587485@nixpkgs.nixlore.dev>
References: <587485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587485/commits/045672c3cb312deeb936a59666016f773097095d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dart/source/default.nix         | 16 ++++---------
 .../source/unbundle-icu-cli-runtime.patch     | 23 +++++++++++++++++++
 .../compilers/flutter/engine/tools.nix        |  4 ++--
 3 files changed, 30 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/source/unbundle-icu-cli-runtime.patch

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 60befe01d2e6..0371fb0b4375 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -6,7 +6,6 @@
   dart-bin,
   debug ? false,
   fetchurl,
-  fetchpatch,
   gitMinimal,
   gitSetupHook,
   icu,
@@ -24,7 +23,7 @@
 }:
 
 let
-  version = "3.13.0";
+  version = "3.14.0";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -75,7 +74,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-kw6bygtcy+yAPLX61CYzcA9l0GRZaI70hB5oY0xJEjU=";
+    outputHash = "sha256-e1I/QRomhosp0fzBHhvjabn6275smSFsNJGVdV7/TOI=";
 
     buildCommand = ''
       mkdir source
@@ -93,9 +92,10 @@ let
       python3 ${tools.depot_tools}/gclient.py sync --no-history --nohooks --noprehooks
       find sdk -name ".versions" -type d -exec rm -rf {} +
       rm --recursive --force sdk/buildtools/sysroot
-      rm --recursive --force sdk/buildtools/linux-arm64
+      rm --recursive --force sdk/buildtools/linux-*
       rm --recursive --force sdk/buildtools/reclient
       rm --recursive --force sdk/buildtools/*/clang
+      rm --recursive --force sdk/third_party/gcloud
       find sdk -type f \( -name "*.snapshot" -o -name "*.dill" -o -name "*.sym" \) -delete
       rm --recursive --force sdk/tools/sdks/dart-sdk
       find . -type l ! -exec test -e {} \; -delete
@@ -138,16 +138,10 @@ dart-bin.overrideAttrs (oldAttrs: {
     ./gcc13.patch
     ./zlib-not-found.patch
     ./custom-flags.patch
-
-    # Remove when upgrading to Dart 3.14:
-    (fetchpatch {
-      name = "dart-ignore-binaryen-warnings.patch";
-      url = "https://github.com/dart-lang/sdk/commit/963b46dfebad01cab9e063fc8b508df227154a31.patch";
-      hash = "sha256-+JY97WFq+UWNoGikXfHIPxBwPdCWV1HYHjhi9pzqVCo=";
-    })
   ]
   ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
     ./unbundle-icu.patch
+    ./unbundle-icu-cli-runtime.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/compilers/dart/source/unbundle-icu-cli-runtime.patch b/pkgs/development/compilers/dart/source/unbundle-icu-cli-runtime.patch
new file mode 100644
index 000000000000..7b7a53e27586
--- /dev/null
+++ b/pkgs/development/compilers/dart/source/unbundle-icu-cli-runtime.patch
@@ -0,0 +1,23 @@
+Make the ICU data dependency of the Dart CLI runtime conditional on
+dart_embed_icu_data, like it already is for the other runtime targets.
+
+This allows building the SDK against the system ICU library.
+
+--- a/runtime/bin/BUILD.gn
++++ b/runtime/bin/BUILD.gn
+@@ -1041,12 +1041,14 @@
+       "..:dart_aotruntime_config",
+       "..:add_empty_macho_section_config",
+     ]
+     extra_defines = [ "DART_CLI_RUNTIME" ]
+     extra_deps = [
+-      ":icudtl_cc",
+       "..:libdart_aotruntime",
+       "../platform:libdart_platform_aotruntime",
+     ]
++    if (dart_embed_icu_data) {
++      extra_deps += [":icudtl_cc"]
++    }
+     extra_sources = [
+       "common_options.h",
+       "gzip.cc",
diff --git a/pkgs/development/compilers/flutter/engine/tools.nix b/pkgs/development/compilers/flutter/engine/tools.nix
index 0076fab49667..4716324fe59b 100644
--- a/pkgs/development/compilers/flutter/engine/tools.nix
+++ b/pkgs/development/compilers/flutter/engine/tools.nix
@@ -9,8 +9,8 @@
   runCommand,
   darwin,
   writeShellScriptBin,
-  depot_toolsCommit ? "580b4ff3f5cd0dcaa2eacda28cefe0f45320e8f7",
-  depot_toolsHash ? "sha256-k+XQSYJQYc9vAUjwrRxaAlX/sK74W45m5byS31hSpwc=",
+  depot_toolsCommit ? "4be4e4628e093c4ad50210db5dcfa05a88280bda",
+  depot_toolsHash ? "sha256-OcqlbkciC0J8ShQqI5lMK/TeqNr9AkCjjckfmfIBvWA=",
   cipdCommit ? "7120a6a515089a3ff5d1f61ff4ee17750dc038af",
   cipdHashes ? {
     "linux-386" = "sha256-CshLfw49uglvWNwWE4K7ucBUF+IZlXDaIQsTXtFEJ8U=";
