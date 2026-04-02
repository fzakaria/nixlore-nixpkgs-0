From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] [WIP] jetbrains.source: switch build to Bazel
Date: Thu, 02 Apr 2026 22:28:20 +0000
Message-ID: <506152.patch.406a68631ea9@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/406a68631ea9decb727713e4776e0e1616f5ec39
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/build-scripts-module-bazel.patch  |  25 ++
 .../patches/jps-dynamic-deps-env-bash.patch   |  11 +
 ...psModelToBazelCommunityOnly-env-bash.patch |  11 +
 .../jetbrains/patches/kotlinc-path.patch      |  29 --
 .../jetbrains/patches/module-bazel.patch      |  36 ++
 .../jetbrains/patches/rules_java_stub.patch   |   8 +
 .../patches/rules_java_toolchains.patch       | 121 +++++++
 .../patches/toolchains_llvm_os_release.patch  |  10 +
 .../editors/jetbrains/source/bazel.nix        |  56 +++
 .../editors/jetbrains/source/build.nix        | 319 +++++++++++-------
 .../editors/jetbrains/source/jps_repo.nix     |  26 --
 .../ba/bazel_8/build-support/bazelPackage.nix |  23 +-
 12 files changed, 497 insertions(+), 178 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/module-bazel.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch
 create mode 100644 pkgs/applications/editors/jetbrains/source/bazel.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/source/jps_repo.nix

diff --git a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
new file mode 100644
index 000000000000..44a4c8bef108
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
@@ -0,0 +1,25 @@
+--- a/platform/build-scripts/bazel/MODULE.bazel
++++ b/platform/build-scripts/bazel/MODULE.bazel
+@@ -5,12 +5,20 @@
+ 
+ bazel_dep(name = "bazel_skylib", version = "1.9.0")
+ bazel_dep(name = "rules_java", version = "9.3.0")
++single_version_override(
++    module_name = "rules_java",
++    patch_strip = 1,
++    patches = [
++        "//build:rules_java_toolchains.patch",
++        "//build:rules_java_stub.patch",
++    ],
++)
++
+ bazel_dep(name = "rules_kotlin", version = "2.2.2")
+ archive_override(
+     module_name = "rules_kotlin",
+-    sha256 = "45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0",
+     strip_prefix = "rules_kotlin-@rulesKotlinRev@",
+-    url = "https://github.com/JetBrains/rules_kotlin/archive/@rulesKotlinRev@.zip",
++    url = "file://@rulesKotlin@",
+ )
+ 
+ bazel_dep(name = "rules_jvm_external", version = "6.10")
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
new file mode 100644
index 000000000000..49ce4a3f8137
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
@@ -0,0 +1,11 @@
+--- a/build/jps_dynamic_deps_community.bzl
++++ b/build/jps_dynamic_deps_community.bzl
+@@ -82,7 +82,7 @@
+         # proper quoting of the script path is important in the case of whitespace in the path, see https://ss64.com/nt/cmd.html
+         res = ctx.execute(["cmd.exe", "/c", '""%s""' % script], quiet = False)
+     else:
+-        res = ctx.execute(["/bin/bash", script], quiet = False)
++        res = ctx.execute(["@bashPath@", script], quiet = False)
+ 
+     if res.return_code != 0:
+         fail("jps-to-bazel failed (%d): %s" % (res.return_code, res.stderr))
diff --git a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
new file mode 100644
index 000000000000..a7001edc8bd9
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
@@ -0,0 +1,11 @@
+--- a/build/jpsModelToBazelCommunityOnly.cmd
++++ b/build/jpsModelToBazelCommunityOnly.cmd
+@@ -9,7 +9,7 @@
+ 
+ script_dir="$(cd "$(dirname "$0")"; pwd)"
+ cd "$script_dir/../platform/build-scripts/bazel"
+-exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
++exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache "$@" //:jps-to-bazel
+ 
+ :CMDSCRIPT
+ 
diff --git a/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch b/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
deleted file mode 100644
index 5a984b42375b..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
+++ /dev/null
@@ -1,29 +0,0 @@
---- a/src/main/java/org/jetbrains/jpsBootstrap/KotlinCompiler.kt
-+++ b/src/main/java/org/jetbrains/jpsBootstrap/KotlinCompiler.kt
-@@ -30,25 +30,7 @@
- 
- 
-   fun downloadAndExtractKotlinCompiler(communityRoot: BuildDependenciesCommunityRoot): Path {
--    // We already have kotlin JPS in the classpath, fetch version from it
--    val kotlincVersion = javaClass.classLoader.getResourceAsStream("META-INF/compiler.version")
--      .use { inputStream -> inputStream!!.readAllBytes().decodeToString() }
--    info("Kotlin compiler version is $kotlincVersion")
--
--    val kotlincUrl = getUriForMavenArtifact(
--      getMavenRepositoryUrl(),
--      "org.jetbrains.kotlin",
--      "kotlin-dist-for-ide",
--      kotlincVersion,
--      "jar")
--    val kotlincDist = if (shouldUseMavenLocal()) {
--      val path = kotlincUrl.toPath()
--      check(path.exists()) { "kotlin-dist-for-ide was not found in the local Maven repository" }
--      path
--    } else {
--      downloadFileToCacheLocation(communityRoot, kotlincUrl)
--    }
--    val kotlinc = extractFileToCacheLocation(communityRoot, kotlincDist)
-+    val kotlinc = Path.of("KOTLIN_PATH_HERE")
-     verbose("Kotlin compiler is at $kotlinc")
-     return kotlinc
-   }
diff --git a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
new file mode 100644
index 000000000000..def6d5c2d2f0
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
@@ -0,0 +1,36 @@
+--- a/MODULE.bazel
++++ b/MODULE.bazel
+@@ -6,11 +6,19 @@
+ bazel_dep(name = "rules_kotlin", version = "2.2.2")
+ archive_override(
+     module_name = "rules_kotlin",
+-    sha256 = "45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0",
+     strip_prefix = "rules_kotlin-@rulesKotlinRev@",
+-    url = "https://github.com/JetBrains/rules_kotlin/archive/@rulesKotlinRev@.zip",
++    url = "file://@rulesKotlin@",
+ )
+ bazel_dep(name = "rules_java", version = "9.3.0")
++single_version_override(
++    module_name = "rules_java",
++    patch_strip = 1,
++    patches = [
++        "//build:rules_java_toolchains.patch",
++        "//build:rules_java_stub.patch",
++    ],
++)
++
+ bazel_dep(name = "rules_jvm", version = "0.0.1")
+ bazel_dep(name = "protobuf", version = "33.4")
+ single_version_override(
+@@ -64,7 +72,10 @@
+ single_version_override(
+     module_name = "toolchains_llvm",
+     patch_strip = 1,
+-    patches = ["//build:toolchains_llvm-windows_support.patch"],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
++    patches = [
++        "//build:toolchains_llvm-windows_support.patch",  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
++        "//build:toolchains_llvm_os_release.patch"
++    ],
+ )
+ 
+ llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
new file mode 100644
index 000000000000..2ed0d78f538e
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
@@ -0,0 +1,8 @@
+--- a/java/bazel/rules/java_stub_template.txt
++++ b/java/bazel/rules/java_stub_template.txt
+@@ -1,4 +1,4 @@
+-#!/usr/bin/env bash
++#!@bashPath@
+ # Copyright 2014 The Bazel Authors. All rights reserved.
+ #
+ # Licensed under the Apache License, Version 2.0 (the "License");
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
new file mode 100644
index 000000000000..9f28c75bdb47
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
@@ -0,0 +1,121 @@
+--- a/toolchains/BUILD
++++ b/toolchains/BUILD
+@@ -199,114 +199,22 @@
+ 
+ alias(
+     name = "ijar",
+-    actual = ":ijar_prebuilt_binary_or_cc_binary",
+-)
+-
+-alias(
+-    name = "ijar_prebuilt_binary_or_cc_binary",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":ijar_prebuilt_binary_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":ijar_prebuilt_binary_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":ijar_prebuilt_binary_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":ijar_prebuilt_binary_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":ijar_prebuilt_binary_windows",
+-        "//conditions:default": "@remote_java_tools//:ijar_cc_binary",
+-    }),
+-)
+-
+-alias(
+-    name = "ijar_prebuilt_binary",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":ijar_prebuilt_binary_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":ijar_prebuilt_binary_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":ijar_prebuilt_binary_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": "ijar_prebuilt_binary_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":ijar_prebuilt_binary_windows",
+-    }),
++    actual = "@remote_java_tools//:ijar_cc_binary",
+ )
+ 
+ alias(
+     name = "singlejar",
+-    actual = ":singlejar_prebuilt_or_cc_binary",
+-)
+-
+-alias(
+-    name = "singlejar_prebuilt_or_cc_binary",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_singlejar_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_singlejar_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_singlejar_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_singlejar_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":prebuilt_singlejar_windows",
+-        "//conditions:default": "@remote_java_tools//:singlejar_cc_bin",
+-    }),
+-)
+-
+-alias(
+-    name = "prebuilt_singlejar",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_singlejar_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_singlejar_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_singlejar_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_singlejar_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":prebuilt_singlejar_windows",
+-    }),
++    actual = "@remote_java_tools//:singlejar_cc_bin",
+ )
+ 
+ alias(
+     name = "one_version",
+-    actual = ":one_version_prebuilt_or_cc_binary",
+-)
+-
+-alias(
+-    name = "one_version_prebuilt_or_cc_binary",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_one_version_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_one_version_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_one_version_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_one_version_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":prebuilt_one_version_windows",
+-        "//conditions:default": "@remote_java_tools//:one_version_cc_bin",
+-    }),
+-)
+-
+-alias(
+-    name = "prebuilt_one_version",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_one_version_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_one_version_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_one_version_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_one_version_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":prebuilt_one_version_windows",
+-    }),
++    actual = "@remote_java_tools//:one_version_cc_bin",
+ )
+ 
+ alias(
+     name = "turbine_direct",
+-    actual = ":turbine_direct_graal_or_java",
+-)
+-
+-alias(
+-    name = "turbine_direct_graal_or_java",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":turbine_direct_graal_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":turbine_direct_graal_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":turbine_direct_graal_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":turbine_direct_graal_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":turbine_direct_graal_windows",
+-        "//conditions:default": "@remote_java_tools//:TurbineDirect",
+-    }),
+-)
+-
+-alias(
+-    name = "turbine_direct_graal",
+-    actual = select({
+-        "@bazel_tools//src/conditions:darwin_arm64": ":turbine_direct_graal_darwin_arm64",
+-        "@bazel_tools//src/conditions:darwin_x86_64": ":turbine_direct_graal_darwin_x86_64",
+-        "@bazel_tools//src/conditions:linux_x86_64": ":turbine_direct_graal_linux",
+-        "@bazel_tools//src/conditions:linux_aarch64": ":turbine_direct_graal_linux_aarch64",
+-        "@bazel_tools//src/conditions:windows": ":turbine_direct_graal_windows",
+-    }),
++    actual = "@remote_java_tools//:TurbineDirect",
+ )
+ 
+ string_setting(
diff --git a/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch b/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch
new file mode 100644
index 000000000000..fadb0ab18128
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/toolchains_llvm_os_release.patch
@@ -0,0 +1,10 @@
+--- a/toolchain/internal/common.bzl
++++ b/toolchain/internal/common.bzl
+@@ -89,6 +89,7 @@
+ ]
+ 
+ def _linux_dist(rctx):
++    return "nixos", "build"
+     info = {}
+     for line in rctx.read("/etc/os-release").splitlines():
+         parts = line.split("=", 1)
diff --git a/pkgs/applications/editors/jetbrains/source/bazel.nix b/pkgs/applications/editors/jetbrains/source/bazel.nix
new file mode 100644
index 000000000000..bc10853c6cfa
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/source/bazel.nix
@@ -0,0 +1,56 @@
+{
+  bazel_8,
+  callPackage,
+  lib,
+  fetchzip,
+  fetchFromGitHub,
+}:
+let
+  bazelBaseVersion = "8.4.2";
+  bazelBaseHash = "sha256-5oNYKHPaDkpunl6oC104Rh1wAEMWfLfvCFdGHlXZn4o=";
+
+  bazelPatchesVersion = "${bazelBaseVersion}-jb_20251027_92";
+  bazelPatchesHash = "sha256-13TD+Wv6qaVIAMy6okb7H1FrPu3zBloHXRuQ2Qe7X50=";
+  bazelPatchesSrc = (
+    fetchFromGitHub {
+      owner = "jetbrains";
+      repo = "bazel";
+      rev = bazelPatchesVersion;
+      hash = bazelPatchesHash;
+    }
+  );
+  # These patches asume the raw git sources of Bazel are used for compiling. However we use the dist sources,
+  # since compiling from the raw sources is a pain. This means some patches aren't relevant to us at this stage.
+  bazelPatchesNames = [
+    "0001-DRAFT-follow-307-temporary-redirect-in-HttpDownloadH.patch"
+    "0002-DRAFT-ignore-credentials-in-favor-of-authorization-f.patch"
+    "0003-DRAFT-pass-remote-cache-headers-to-HttpCacheClient-i.patch"
+    "0004-DRAFT-fallback-to-USERPROFILE-environment-variable-w.patch"
+    "0007-DRAFT-add-zstd-to-accept-encoding-in-HttpDownloadHan.patch"
+    "0009-DRAFT-use-recursive-file-watcher-on-Windows-in-Watch.patch"
+    "0010-DRAFT-check-junctions-by-is-other-in-WindowsFileSyst.patch"
+    "0011-DRAFT-make-last-change-time-lazy-in-WindowsFileSyste.patch"
+    "0012-DRAFT-add-WindowsFileSystem-readdir-to-traverse-entr.patch"
+    "0013-DRAFT-switch-to-jbrsdk-v25b176.4.patch"
+    "0014-DRAFT-switch-back-to-zulu-v21.40.17-on-windows-arm64.patch"
+    #"0015-Allow-platform-specific-startup-bazelrc-flags.patch"
+  ];
+in
+(bazel_8.override { version = "${bazelPatchesVersion}"; }).overrideAttrs (
+  finalAttrs: oldAttrs: {
+    src = fetchzip {
+      url = "https://github.com/bazelbuild/bazel/releases/download/${bazelBaseVersion}/bazel-${bazelBaseVersion}-dist.zip";
+      hash = bazelBaseHash;
+      stripRoot = false;
+    };
+    # add jb patches
+    patches =
+      (oldAttrs.patches or [ ]) ++ (lib.map (v: "${bazelPatchesSrc}/patches/" + v) bazelPatchesNames);
+
+    passthru = (oldAttrs.passthru or { }) // {
+      # Currently not available through top-level - is potentially pending to be rolled back into `buildBazelPackage`.
+      package = callPackage ../../../../by-name/ba/bazel_8/build-support/bazelPackage.nix { };
+      derivation = callPackage ../../../../by-name/ba/bazel_8/build-support/bazelDerivation.nix { };
+    };
+  }
+)
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 564fd9207e8b..25fad6d8a231 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -1,15 +1,22 @@
+# TODO: Remove unused inputs & patches, etc.
 {
   fetchFromGitHub,
   fetchurl,
   fetchzip,
   lib,
   linkFarm,
-  makeWrapper,
   runCommand,
   stdenv,
-  stdenvNoCC,
   rustPlatform,
   callPackage,
+  bash,
+  replaceVars,
+  gcc,
+  which,
+  # TODO REMOVE
+  breakpointHook,
+  # TODO REMOVE
+  strace,
 
   ant,
   cmake,
@@ -17,7 +24,6 @@
   glib,
   glibc,
   jetbrains,
-  kotlin,
   libdbusmenu,
   maven,
   p7zip,
@@ -37,13 +43,29 @@
   kotlin-jps-plugin,
 }:
 let
-  kotlin' = kotlin.overrideAttrs (oldAttrs: {
-    version = "2.3.20-RC2";
-    src = fetchurl {
-      url = oldAttrs.src.url;
-      hash = "sha256-eBtUqFfry7ttW25bSlTirUgNC4E6xl7UjGNu9KgfjZA=";
-    };
-  });
+  bazel = callPackage ./bazel.nix { };
+
+  # If the build fails, try bumping up the registry commit.
+  bazelRegistry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "f1d6000991e45176b121b6ca35b6bf5e24fa9a26";
+    hash = "sha256-cAEpCekXY4kT/Y4Un79yyRI3VQUj3NhfF5YCXG1T6qM=";
+  };
+
+  rulesKotlinRev = "30e89b8f9a246952e14eb6f56c2265a46bf4dc54";
+  rulesKotlin = fetchurl {
+    url = "https://github.com/JetBrains/rules_kotlin/archive/${rulesKotlinRev}.zip";
+    hash = "sha256-Raj3P9Zj3wLf0pJc974CoDsHXdFPi0c91FT+6qKOVNA=";
+  };
+
+  localJdkVersion = "local_jdk_21";
+  bazelArgs = [
+    #"--verbose_failures"
+    #"--sandbox_debug"
+    "--extra_toolchains=@@rules_java++toolchains+local_jdk//:all"
+    # more flags are patched into the bazelrc files below
+  ];
 
   jbr = jetbrains.jdk-no-jcef-21;
 
@@ -61,10 +83,43 @@ let
     hash = androidHash;
   };
 
-  src = runCommand "source" { } ''
+  javaStubPatch = (
+    replaceVars ../patches/rules_java_stub.patch {
+      bashPath = lib.getExe bash;
+    }
+  );
+
+  src = runCommand "intellij-community-source" { } ''
     cp -r ${ideaSrc} $out
     chmod +w -R $out
     cp -r ${androidSrc} $out/android
+
+    # -- Patches for the Bazel build process
+    # Enable detection of the CPP toolchain
+    substituteInPlace $out/common.bazelrc --replace-fail "common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1" ""
+    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1" ""
+
+    # Switch to local JDK (JBR)
+    substituteInPlace $out/common.bazelrc --replace-fail "common --tool_java_runtime_version=remotejbr_21" "common --tool_java_runtime_version=${localJdkVersion}"
+    substituteInPlace $out/common.bazelrc --replace-fail "common --java_runtime_version=remotejbr_21" "common --java_runtime_version=${localJdkVersion}"
+    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "build --tool_java_runtime_version=remotejdk_21" "build --tool_java_runtime_version=${localJdkVersion}"
+    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "build --java_runtime_version=remotejdk_21" "build --java_runtime_version=${localJdkVersion}"
+
+    # Patch the version number (remove JetBrains/ prefix)
+    substituteInPlace $out/.bazelversion --replace-fail "JetBrains/" ""
+    substituteInPlace $out/platform/build-scripts/bazel/.bazelversion --replace-fail "JetBrains/" ""
+
+    # Build java tools from source - see https://github.com/tweag/rules_nixpkgs/issues/690
+    cp ${../patches/rules_java_toolchains.patch} $out/build/rules_java_toolchains.patch
+    cp ${../patches/rules_java_toolchains.patch} $out/platform/build-scripts/bazel/build/rules_java_toolchains.patch
+    # Fix /usr/bin/env usage in the Java stub
+    cp ${javaStubPatch} $out/build/rules_java_stub.patch
+    cp ${javaStubPatch} $out/platform/build-scripts/bazel/build/rules_java_stub.patch
+    # Patch for OS detection in llvm_toolchains
+    cp ${../patches/toolchains_llvm_os_release.patch} $out/build/toolchains_llvm_os_release.patch
+    cp ${../patches/toolchains_llvm_os_release.patch} $out/platform/build-scripts/bazel/build/toolchains_llvm_os_release.patch
+    # patches are added to MODULE.bazel files in the patches section. - BUILD.bazel file needed to be appliable
+    touch $out/platform/build-scripts/bazel/build/BUILD.bazel
   '';
 
   libdbusmenu-jb = libdbusmenu.overrideAttrs (old: {
@@ -135,41 +190,6 @@ let
     ];
   };
 
-  jpsRepo = callPackage ./jps_repo.nix { inherit jpsHash src jbr; };
-
-  jps-bootstrap = stdenvNoCC.mkDerivation {
-    pname = "jps-bootstrap";
-    version = buildNumber;
-    inherit src;
-    sourceRoot = "${src.name}/platform/jps-bootstrap";
-    nativeBuildInputs = [
-      ant
-      makeWrapper
-      jbr
-    ];
-    patches = [ ../patches/kotlinc-path.patch ];
-    postPatch = "sed -i 's|KOTLIN_PATH_HERE|${kotlin'}|' src/main/java/org/jetbrains/jpsBootstrap/KotlinCompiler.kt";
-    buildPhase = ''
-      runHook preBuild
-
-      BUILD_HOME=$(mktemp -d)
-      ant -Duser.home=${jpsRepo} -Dbuild.dir="$BUILD_HOME" -f jps-bootstrap-classpath.xml
-
-      runHook postBuild
-    '';
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/java/
-      cp "$BUILD_HOME/jps-bootstrap.classes.jar" $out/share/java/jps-bootstrap.jar
-      cp -r "$BUILD_HOME/jps-bootstrap.out.lib" $out/share/java/jps-bootstrap-classpath
-      makeWrapper ${jbr}/bin/java $out/bin/jps-bootstrap \
-        --add-flags "-cp $out/share/java/jps-bootstrap-classpath/'*' org.jetbrains.jpsBootstrap.JpsBootstrapMain"
-
-      runHook postInstall
-    '';
-  };
-
   artefactsJson = lib.importJSON mvnDeps;
   mkRepoEntry = entry: {
     name = ".m2/repository/" + entry.path;
@@ -210,16 +230,11 @@ let
       hash = kotlin-jps-plugin.hash;
     };
 
-  targetClass =
-    if buildType == "pycharm" then
-      "intellij.pycharm.community.build"
-    else
-      "intellij.idea.community.build";
-  targetName =
+  bazelTarget =
     if buildType == "pycharm" then
-      "PyCharmCommunityInstallersBuildTarget"
+      "@community//python/build:i_build_target"
     else
-      "OpenSourceCommunityInstallersBuildTarget";
+      "//build:i_build_target";
 
   xplat-launcher = fetchzip {
     urls = [
@@ -230,82 +245,148 @@ let
     stripRoot = false;
   };
 
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
+  patches = [
+    (replaceVars ../patches/module-bazel.patch {
+      inherit rulesKotlin rulesKotlinRev;
+    })
+    (replaceVars ../patches/build-scripts-module-bazel.patch {
+      inherit rulesKotlin rulesKotlinRev;
+    })
+    (replaceVars ../patches/jps-dynamic-deps-env-bash.patch {
+      bashPath = lib.getExe bash;
+    })
+    (replaceVars ../patches/jpsModelToBazelCommunityOnly-env-bash.patch {
+      bazelRunArgs = lib.join " " bazelArgs;
+      registry = bazelRegistry;
+    })
+  ];
+
+  refreshedLockfile = bazel.derivation {
+    inherit version;
+    name = "intellij-community-lockfile";
+
+    inherit src patches;
+
+    bazel = bazel;
+    targets = [ ];
+    registry = bazelRegistry;
+
+    commandArgs = [ "--lockfile_mode=refresh" ];
+    command = "mod deps";
+
+    installPhase = ''
+      cp MODULE.bazel.lock $out
+    '';
+
+    outputHash = "sha256-io00dmNl6f7ywoo4mrEdzrzdmdy5qrLDX2LalpdpKfU=";
+    outputHashAlgo = "sha256";
+
+  };
+
   pname = "${buildType}-oss";
-  inherit version buildNumber;
-  name = "${finalAttrs.pname}-${version}.tar.gz";
-  inherit src;
+
+in
+bazel.package {
+  inherit version;
+  name = "${pname}-${version}.tar.gz";
+
+  inherit src patches;
+
   nativeBuildInputs = [
     p7zip
     jbr
-    jps-bootstrap
+    bazel
+    gcc
+    which
+    # TODO: Remove
+    breakpointHook
+    # TODO: Remove
+    strace
   ];
-  repo = mvnRepo;
 
-  patches = [
-    ../patches/no-download.patch
-    ../patches/disable-sbom-generation.patch
-    ../patches/bump-jackson-core-in-source.patch
-  ];
+  bazel = bazel;
+  targets = [ bazelTarget ];
+  registry = bazelRegistry;
+  commandArgs = bazelArgs;
+
+  #patches = [
+  #../patches/no-download.patch
+  #../patches/disable-sbom-generation.patch
+  #../patches/bump-jackson-core-in-source.patch
+  #];
 
   # Regarding brokenPlugins.json:
   #  We provide an empty brokenPlugins.json because the original file is 2.8 MB in size and can't be reliably
   #  downloaded without hash changes. The file is not important for the IDEs to function properly.
-  postPatch = ''
-    cp ${restarter}/bin/restarter bin/linux/amd64/restarter
-    cp ${fsnotifier}/bin/fsnotifier bin/linux/amd64/fsnotifier
-    cp ${libdbm}/lib/libdbm.so bin/linux/amd64/libdbm.so
-
-    substituteInPlace \
-      platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
-      --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}' \
-      --replace-fail 'KOTLIN_PATH_HERE' '${kotlin'}'
-    substituteInPlace \
-      platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt \
-      --replace-fail 'JDK_PATH_HERE' '${jbr}/lib/openjdk'
-    substituteInPlace \
-      platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt \
-      --replace-fail 'BROKEN_PLUGINS_HERE' '${./brokenPlugins.json}'
-    substituteInPlace \
-      platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt \
-      --replace-fail 'XPLAT_LAUNCHER_PREBUILT_PATH_HERE' '${xplat-launcher}'
-    substituteInPlace \
-      build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt \
-      --replace-fail 'MAVEN_REPO_HERE' '${mvnRepo}/.m2/repository/' \
-      --replace-fail 'MAVEN_PATH_HERE' '${maven}/maven'
-
-    echo '${buildNumber}.SNAPSHOT' > build.txt
-  '';
-
-  configurePhase = ''
-    runHook preConfigure
-
-    ln -s "$repo"/.m2 ../.m2
-    export JPS_BOOTSTRAP_COMMUNITY_HOME="$PWD"
-    jps-bootstrap \
-      -Dbuild.number=${buildNumber} \
-      -Djps.kotlin.home=${kotlin'} \
-      -Dintellij.build.target.os=linux \
-      -Dintellij.build.target.arch=x64 \
-      -Dintellij.build.skip.build.steps=mac_artifacts,mac_dmg,mac_sit,windows_exe_installer,windows_sign,repair_utility_bundle_step,sources_archive \
-      -Dintellij.build.unix.snaps=false \
-      --java-argfile-target=java_argfile \
-      "$PWD" \
-      ${targetClass} \
-      ${targetName}
-
-    runHook postConfigure
+  #postPatch = ''
+  #  cp ${restarter}/bin/restarter bin/linux/amd64/restarter
+  #  cp ${fsnotifier}/bin/fsnotifier bin/linux/amd64/fsnotifier
+  #  cp ${libdbm}/lib/libdbm.so bin/linux/amd64/libdbm.so
+  #
+  #  substituteInPlace \
+  #    platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
+  #    --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}' \
+  #    --replace-fail 'KOTLIN_PATH_HERE' '${kotlin'}'
+  #  substituteInPlace \
+  #    platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt \
+  #    --replace-fail 'JDK_PATH_HERE' '${jbr}/lib/openjdk'
+  #  substituteInPlace \
+  #    platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt \
+  #    --replace-fail 'BROKEN_PLUGINS_HERE' '${./brokenPlugins.json}'
+  #  substituteInPlace \
+  #    platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt \
+  #    --replace-fail 'XPLAT_LAUNCHER_PREBUILT_PATH_HERE' '${xplat-launcher}'
+  #  substituteInPlace \
+  #    build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt \
+  #    --replace-fail 'MAVEN_REPO_HERE' '${mvnRepo}/.m2/repository/' \
+  #    --replace-fail 'MAVEN_PATH_HERE' '${maven}/maven'
+  #
+  #  echo '${buildNumber}.SNAPSHOT' > build.txt
+  #'';
+
+  #configurePhase = ''
+  #  runHook preConfigure
+  #
+  #  ln -s "$repo"/.m2 ../.m2
+  #  export JPS_BOOTSTRAP_COMMUNITY_HOME="$PWD"
+  #  jps-bootstrap \
+  #    -Dbuild.number=${buildNumber} \
+  #    -Djps.kotlin.home=${kotlin'} \
+  #    -Dintellij.build.target.os=linux \
+  #    -Dintellij.build.target.arch=x64 \
+  #    -Dintellij.build.skip.build.steps=mac_artifacts,mac_dmg,mac_sit,windows_exe_installer,windows_sign,repair_utility_bundle_step,sources_archive \
+  #    -Dintellij.build.unix.snaps=false \
+  #    --java-argfile-target=java_argfile \
+  #    "$PWD" \
+  #    ${targetClass} \
+  #    ${targetName}
+  #
+  #  runHook postConfigure
+  #'';
+
+  bazelPreBuild = ''
+    cp ${refreshedLockfile} MODULE.bazel.lock
   '';
-  buildPhase = ''
-    runHook preBuild
 
-    java \
-      -Djps.kotlin.home=${kotlin'} \
-      "@java_argfile"
+  bazelRepoCacheFOD = {
+    outputHash =
+      {
+        aarch64-linux = ""; # TODO
+        x86_64-linux = "sha256-ZohckA5lbdvA5kIK9wQn1l9Z9W64KMRJF69J2tmBu0Q=";
+      }
+      .${stdenv.hostPlatform.system};
+    outputHashAlgo = "sha256";
+  };
 
-    runHook postBuild
-  '';
+  #buildPhase = ''
+  #  runHook preBuild
+  #
+  #  java \
+  #    -Djps.kotlin.home=${kotlin'} \
+  #   "@java_argfile"
+  #
+  #  runHook postBuild
+  #'';
   installPhase = ''
     runHook preInstall
     mv out/*/artifacts/*-no-jbr.tar.gz $out
@@ -318,7 +399,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       buildNumber
       libdbm
       fsnotifier
-      jps-bootstrap
+      #jps-bootstrap
       ;
   };
-})
+}
diff --git a/pkgs/applications/editors/jetbrains/source/jps_repo.nix b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
deleted file mode 100644
index 017d519eb420..000000000000
--- a/pkgs/applications/editors/jetbrains/source/jps_repo.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  runCommand,
-  ant,
-  jbr,
-
-  jpsHash,
-  src,
-}:
-runCommand "jps-bootstrap-repository"
-  {
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = jpsHash;
-    nativeBuildInputs = [
-      ant
-      jbr
-    ];
-  }
-  ''
-    ant -Duser.home=$out -Dbuild.dir=$(mktemp -d) -f ${src}/platform/jps-bootstrap/jps-bootstrap-classpath.xml
-    find $out -type f \( \
-      -name \*.lastUpdated \
-      -o -name resolver-status.properties \
-      -o -name _remote.repositories \) \
-      -delete
-  ''
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index 8f0c34186ab0..c6d7e5ec2252 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -16,6 +16,7 @@
   startupArgs ? [ ],
   commandArgs ? [ ],
   env ? { },
+  patches ? [ ],
   serverJavabase ? null,
   registry ? null,
   bazelRepoCacheFOD ? {
@@ -26,10 +27,12 @@
     outputHash = null;
     outputHashAlgo = "sha256";
   },
+  bazelPreBuild ? "",
   installPhase,
   buildInputs ? [ ],
   nativeBuildInputs ? [ ],
   autoPatchelfIgnoreMissingDeps ? null,
+  passthru ? { },
 }:
 let
   # FOD produced by `bazel fetch`
@@ -49,6 +52,7 @@ let
           version
           sourceRoot
           env
+          patches
           buildInputs
           nativeBuildInputs
           ;
@@ -62,7 +66,7 @@ let
         command = "fetch";
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
-        bazelPreBuild = ''
+        bazelPreBuild = bazelPreBuild + ''
           mkdir repo_cache
         '';
         installPhase = ''
@@ -92,6 +96,7 @@ let
               version
               sourceRoot
               env
+              patches
               buildInputs
               nativeBuildInputs
               ;
@@ -106,7 +111,7 @@ let
             command = "vendor";
             outputHashMode = "recursive";
             commandArgs = [ "--vendor_dir=vendor_dir" ] ++ commandArgs;
-            bazelPreBuild = ''
+            bazelPreBuild = bazelPreBuild + ''
               mkdir vendor_dir
             '';
             bazelPostBuild = ''
@@ -146,10 +151,16 @@ let
       version
       sourceRoot
       env
+      patches
       buildInputs
       nativeBuildInputs
       ;
-    inherit registry bazelRepoCache bazelVendorDeps;
+    inherit
+      registry
+      bazelRepoCache
+      bazelVendorDeps
+      bazelPreBuild
+      ;
     inherit
       bazel
       targets
@@ -159,6 +170,10 @@ let
       ;
     inherit installPhase;
     command = "build";
+
+    passthru = passthru // {
+      inherit bazelRepoCache bazelVendorDeps;
+    };
   };
 in
-package // { passthru = { inherit bazelRepoCache bazelVendorDeps; }; }
+package
