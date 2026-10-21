From: "Michael Krasnyk" <michael.krasnyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_9: 9.2.0 -> 9.3.3
Date: Wed, 21 Oct 2026 05:43:55 +0000
Message-ID: <576696.patch.227466fc6331@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696/commits/227466fc6331ab27f66d70b744219b0c4a8b9647
X-GitHub-Login: oxidase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_9/package.nix                 | 13 +++++++------
 .../ba/bazel_9/patches/apple_cc_toolchain.patch     |  8 ++++----
 pkgs/by-name/ba/bazel_9/patches/default_bash.patch  | 11 +++++++++++
 pkgs/by-name/ba/bazel_9/patches/deps_patches.patch  |  4 ++--
 pkgs/by-name/ba/bazel_9/patches/usr_bin_env.patch   |  2 +-
 pkgs/by-name/fc/fcitx5-mozc/package.nix             |  2 +-
 pkgs/by-name/mo/mozc/package.nix                    |  2 +-
 pkgs/by-name/pe/perf_data_converter/package.nix     |  2 +-
 pkgs/by-name/ve/verible/package.nix                 |  2 +-
 9 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 627d92408c22..7e52c35d6ed1 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -29,7 +29,7 @@
   cctools,
   # Allow to independently override the jdks used to build and run respectively
   jdk_headless,
-  version ? "9.2.0",
+  version ? "9.3.3",
 }:
 
 let
@@ -90,7 +90,7 @@ let
 
   src = fetchzip {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-sL6fIV2K/00nx1+SrQTWnsPqfg6amHx4053UZNwgg0o=";
+    hash = "sha256-rvc+e935XbrXwsUtFSiVyQLNSTsbp7cAORefWFbrKO4=";
     stripRoot = false;
   };
 
@@ -297,10 +297,11 @@ stdenv.mkDerivation rec {
     #       to disassemble Jar (slow) or hardcode known references
     mkdir -p $out/nix-support
     INSTALL_BASE=$(./output/bazel --batch info install_base)
-    find "$INSTALL_BASE" -type f -exec \
-       ${gnugrep}/bin/grep --text --only-matching --no-filename "$NIX_STORE/[^/]*" '{}' \; \
-    | sort -u >> $out/nix-support/depends
-
+    {
+      find "$INSTALL_BASE" -type f -exec \
+        ${gnugrep}/bin/grep --text --only-matching --no-filename "$NIX_STORE/[^/]*" '{}' \;
+      unzip -p "$INSTALL_BASE/A-server.jar" | ${gnugrep}/bin/grep --text --only-matching "$NIX_STORE/[^/]*"
+    } | sort -u >> $out/nix-support/depends
     mkdir -p $out/bin
 
     # official wrapper scripts that searches for $WORKSPACE_ROOT/tools/bazel if
diff --git a/pkgs/by-name/ba/bazel_9/patches/apple_cc_toolchain.patch b/pkgs/by-name/ba/bazel_9/patches/apple_cc_toolchain.patch
index d4200896a439..5fc2422ab309 100644
--- a/pkgs/by-name/ba/bazel_9/patches/apple_cc_toolchain.patch
+++ b/pkgs/by-name/ba/bazel_9/patches/apple_cc_toolchain.patch
@@ -5,14 +5,14 @@ index 62c1c29d67..d845a0e98d 100644
 @@ -39,10 +39,10 @@ bazel_dep(name = "with_cfg.bzl", version = "0.13.0")
  bazel_dep(name = "zlib", version = "1.3.1.bcr.7")
  bazel_dep(name = "zstd-jni", version = "1.5.6-9")
- 
+
 -# Depend on apple_support first and then rules_cc so that the Xcode toolchain
 -# from apple_support wins over the generic Unix toolchain from rules_cc.
--bazel_dep(name = "apple_support", version = "1.24.5")
+-bazel_dep(name = "apple_support", version = "2.5.2")
 +# Depend on apple_support second after rules_cc so that the Xcode toolchain
 +# from apple_support does not win over the generic Unix toolchain from rules_cc.
  bazel_dep(name = "rules_cc", version = "0.2.17")
-+bazel_dep(name = "apple_support", version = "1.24.5")
- 
++bazel_dep(name = "apple_support", version = "2.5.2")
+
  # The starlark rules in @rules_cc are hidden behind macros but docgen needs to
  # load the rule class directly, so we need to expose the cc_compatibility_proxy
diff --git a/pkgs/by-name/ba/bazel_9/patches/default_bash.patch b/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
index 435558b8b137..81215883faa2 100644
--- a/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
+++ b/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
@@ -1,5 +1,16 @@
 diff --git a/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java b/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
 index 8ac0c2bb97..4233eccf19 100644
+--- a/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java
++++ b/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java
+@@ -43,7 +43,7 @@
+   @Override
+   public Artifact commandAsScript(RuleContext ruleContext, String command) {
+     String scriptFileName = ruleContext.getTarget().getName() + scriptNameSuffix;
+-    String scriptFileContents = "#!/bin/bash\n" + command;
++    String scriptFileContents = "#!@defaultBash@\n" + command;
+     return FileWriteAction.createFile(
+         ruleContext, scriptFileName, scriptFileContents, /*executable=*/ true);
+   }
 --- a/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
 +++ b/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
 @@ -87,16 +87,16 @@ public class BazelRuleClassProvider {
diff --git a/pkgs/by-name/ba/bazel_9/patches/deps_patches.patch b/pkgs/by-name/ba/bazel_9/patches/deps_patches.patch
index 96bdec88ad75..b2dff22a9b65 100644
--- a/pkgs/by-name/ba/bazel_9/patches/deps_patches.patch
+++ b/pkgs/by-name/ba/bazel_9/patches/deps_patches.patch
@@ -43,6 +43,6 @@ index 8b49dac324..13e24c9f5c 100644
 +    patch_strip = 1,
 +)
 +
- bazel_dep(name = "apple_support", version = "1.24.5")
- 
+ bazel_dep(name = "apple_support", version = "2.5.2")
+
  # The starlark rules in @rules_cc are hidden behind macros but docgen needs to
diff --git a/pkgs/by-name/ba/bazel_9/patches/usr_bin_env.patch b/pkgs/by-name/ba/bazel_9/patches/usr_bin_env.patch
index b5ee1ca6d135..d5ae0eca5148 100644
--- a/pkgs/by-name/ba/bazel_9/patches/usr_bin_env.patch
+++ b/pkgs/by-name/ba/bazel_9/patches/usr_bin_env.patch
@@ -36,7 +36,7 @@ index dbed0e7576..421c432d3e 100755
 --- a/src/main/cpp/generate_jvm_module_options.sh
 +++ b/src/main/cpp/generate_jvm_module_options.sh
 @@ -1,4 +1,4 @@
--#!/bin/bash
+-#!/usr/bin/env bash
 +#!@usrBinEnv@ bash
  #
  # Copyright 2025 The Bazel Authors. All rights reserved.
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 2b794801cf0d..ef1d42023f93 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -59,7 +59,7 @@ let
       buildInputs
       bazelArgs
       ;
-    hash = "sha256-1Z5lNVNgXRagNCIrTclnXILk/x554/xTZ/AAadNBKJI=";
+    hash = "sha256-POfx1mq/WL903N03XOHxWlJM/aN+IQWu8Uhgp2VBetI=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 0773e07ff675..d0417e1563b8 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -184,7 +184,7 @@ let
       "unix/ibus:ibus_mozc"
       "unix/emacs:mozc_emacs_helper"
     ];
-    hash = "sha256-7qZhXZWxHqAxf6iv7yTX5m1Yjv4B5t4k7dxVJxl/5Q4=";
+    hash = "sha256-+g7qIk3xBETNeVh/PzIXXeFg6qphYBu2SvrgLjyi4ZQ=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index e5987525a26f..0bf9f27de440 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -36,7 +36,7 @@ buildBazelPackage {
   ];
 
   fetchAttrs = {
-    hash = "sha256-aiKFVuOWi9/Ex+7+2L0Sb8ac9tqqVc4zRW+fLjOHtWI=";
+    hash = "sha256-W9UGjB2EDCQYrx/sUfNTQ+G4xjU/ejekgQ25g2sWK5Y=";
   };
 
   nativeBuildInputs = [ jdk ];
diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 49eea1bc9c70..f0d13f1498bc 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -61,7 +61,7 @@ buildBazelPackage {
     preInstall = ''
       find $bazelOut/external/abseil-cpp* -type f -name BUILD.bazel -exec sed -i -e 's/"layering_check",//g' {} \;
     '';
-    hash = "sha256-Zz/WoHofZA4zVJB6BAxljtJqg6FlvbO7NjQIvP4431Q=";
+    hash = "sha256-G/CNVTyyrlMsJJPb7dWnre13vr2T4br6uN1mPLSzD7w=";
   };
 
   nativeBuildInputs = [
