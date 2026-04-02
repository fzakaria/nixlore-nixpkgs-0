From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] jetbrains.oss: finalize bazel build
Date: Thu, 02 Apr 2026 22:28:26 +0000
Message-ID: <506152.patch.01520d30f515@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/01520d30f515389659913996ee3731af1a767a82
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Ivankov <boltzmannrain@gmail.com>
---
 .../editors/jetbrains/ides/idea-oss.nix       |   1 +
 .../editors/jetbrains/ides/pycharm-oss.nix    |   1 +
 .../editors/jetbrains/patches/bash.patch      |  14 +
 .../editors/jetbrains/patches/bazel.patch     |  69 +++
 .../patches/build-scripts-module-bazel.patch  |  32 --
 .../editors/jetbrains/patches/cc.patch        |  14 +
 .../jetbrains/patches/cc_wrapper.patch        |  11 +
 .../patches/jps-dynamic-deps-env-bash.patch   |  11 -
 .../patches/jps-to-bazel-env-bash.patch       |  11 -
 ...psModelToBazelCommunityOnly-env-bash.patch |  12 -
 .../jetbrains/patches/module-bazel.patch      |  58 ---
 .../editors/jetbrains/patches/module.patch    | 117 +++++
 .../jetbrains/patches/no-download.patch       |  16 +-
 .../editors/jetbrains/patches/package.nix     | 175 +++++++
 .../jetbrains/patches/rules_java_stub.patch   |  42 +-
 .../patches/rules_java_toolchains.patch       | 130 -----
 .../rules_python_patch_host_python.patch      |  20 -
 .../editors/jetbrains/source/bazel.nix        |   2 +
 .../editors/jetbrains/source/build.nix        | 446 +++++++++---------
 .../ba/bazel_8/build-support/bazelPackage.nix |   7 +-
 20 files changed, 680 insertions(+), 509 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bash.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bazel.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/cc.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/module-bazel.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/module.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/package.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index 45e865e18944..8e526e807857 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -69,5 +69,6 @@ mkJetBrainsProduct {
     ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [ "x86_64-linux" ]; # see source.nix - also some deps only support x86_64-linux anyway right now
   };
 }
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index edc52c8f5d71..5ccee0a5096d 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -62,6 +62,7 @@ in
     ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [ "x86_64-linux" ]; # see source.nix - also some deps only support x86_64-linux anyway right now
   };
 }).overrideAttrs
   pyCharmCommonOverrides
diff --git a/pkgs/applications/editors/jetbrains/patches/bash.patch b/pkgs/applications/editors/jetbrains/patches/bash.patch
new file mode 100644
index 000000000000..92424bbb2451
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/bash.patch
@@ -0,0 +1,14 @@
+diff --git a/build/jps_dynamic_deps_community.bzl b/build/jps_dynamic_deps_community.bzl
+index 56c0d4e90b74..d68a75dbca4a 100644
+--- a/build/jps_dynamic_deps_community.bzl
++++ b/build/jps_dynamic_deps_community.bzl
+@@ -82,7 +82,7 @@ def _targets_repo_impl(ctx):
+         # proper quoting of the script path is important in the case of whitespace in the path, see https://ss64.com/nt/cmd.html
+         res = ctx.execute(["cmd.exe", "/c", '""%s""' % script], quiet = False)
+     else:
+-        res = ctx.execute(["/bin/bash", script], quiet = False)
++        res = ctx.execute(["@bash@", script], quiet = False)
+ 
+     if res.return_code != 0:
+         fail("jps-to-bazel failed (%d): %s" % (res.return_code, res.stderr))
+
diff --git a/pkgs/applications/editors/jetbrains/patches/bazel.patch b/pkgs/applications/editors/jetbrains/patches/bazel.patch
new file mode 100644
index 000000000000..d5ea166e9071
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/bazel.patch
@@ -0,0 +1,69 @@
+diff --git a/build/jpsModelToBazelCommunityOnly.cmd b/build/jpsModelToBazelCommunityOnly.cmd
+index 80dbbb6122d2..75d23293d85e 100755
+--- a/build/jpsModelToBazelCommunityOnly.cmd
++++ b/build/jpsModelToBazelCommunityOnly.cmd
+@@ -9,7 +9,7 @@ export RUN_WITHOUT_ULTIMATE_ROOT=true
+ 
+ script_dir="$(cd "$(dirname "$0")"; pwd)"
+ cd "$script_dir/../platform/build-scripts/bazel"
+-exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
++exec @bazel@ run @commandArgs@ "$@" //:jps-to-bazel
+ 
+ :CMDSCRIPT
+
+diff --git a/platform/build-scripts/bazel/jps-to-bazel.cmd b/platform/build-scripts/bazel/jps-to-bazel.cmd
+index f33d4ca6bb49..3195de8d4ca3 100755
+--- a/platform/build-scripts/bazel/jps-to-bazel.cmd
++++ b/platform/build-scripts/bazel/jps-to-bazel.cmd
+@@ -9,7 +9,7 @@ script_dir="$(cd "$(dirname "$0")"; pwd)"
+ root="$script_dir/../../../.."
+ 
+ cd "$script_dir"
+-exec /bin/bash "$root/bazel.cmd" run //:jps-to-bazel -- "$@"
++exec @bazel@ run @commandArgs@ //:jps-to-bazel -- "$@"
+ :CMDSCRIPT
+ 
+ pushd "%~dp0"
+
+diff --git a/bazel-build-all-community.cmd b/bazel-build-all-community.cmd
+index ed59fbe48ad5..17caf4956340 100755
+--- a/bazel-build-all-community.cmd
++++ b/bazel-build-all-community.cmd
+@@ -8,7 +8,7 @@ set -eu
+ root="$(cd "$(dirname "$0")"; pwd)"
+ 
+ cd "$root"
+-exec /bin/bash "$root/bazel.cmd" build //... @rules_jvm//... @lib//...
++exec @bazel@ build @commandArgs@ //... @rules_jvm//... @lib//...
+ :CMDSCRIPT
+ 
+ pushd "%~dp0"
+
+diff --git a/build/assertJpsModelToBazelCommunityPaths.sh b/build/assertJpsModelToBazelCommunityPaths.sh
+index b147061c7f4e..0cda7e02bde0 100755
+--- a/build/assertJpsModelToBazelCommunityPaths.sh
++++ b/build/assertJpsModelToBazelCommunityPaths.sh
+@@ -14,6 +14,6 @@ echo "Bazel output base: $output_base"
+ ./bazel-build-all-community.cmd
+ 
+ cd "$script_dir/../platform/build-scripts/bazel"
+-exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel -- \
++exec @bazel@ run @commandArgs@ "$@" //:jps-to-bazel -- \
+   "--assert-all-library-roots-exist-with-output-base=$output_base" \
+   --assert-all-module-outputs-exist
+
+diff --git a/build/run_build_target.sh b/build/run_build_target.sh
+index f88147ba39ce..d4eae90d84c9 100755
+--- a/build/run_build_target.sh
++++ b/build/run_build_target.sh
+@@ -19,7 +19,7 @@ done
+ 
+ cd "$root"
+ if [ ${#args[@]} -eq 0 ]; then
+-  exec /bin/bash "$root/bazel.cmd" run "$build_target_name" --
++  exec @bazel@ run @commandArgs@ "$build_target_name" --
+ else
+-  exec /bin/bash "$root/bazel.cmd" run "$build_target_name" -- "${args[@]}"
++  exec @bazel@ run @commandArgs@ "$build_target_name" -- "${args[@]}"
+ fi
+
diff --git a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
deleted file mode 100644
index fd5dcf8a2498..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/build-scripts-module-bazel.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/platform/build-scripts/bazel/MODULE.bazel
-+++ b/platform/build-scripts/bazel/MODULE.bazel
-@@ -4,6 +4,14 @@
- )
- 
- bazel_dep(name = "rules_java", version = "9.3.0")
-+single_version_override(
-+    module_name = "rules_java",
-+    patch_strip = 1,
-+    patches = [
-+        "//build:rules_java_toolchains.patch",
-+        "//build:rules_java_stub.patch",
-+    ],
-+)
- bazel_dep(name = "rules_kotlin", version = "2.2.2")
- archive_override(
-     module_name = "rules_kotlin",
-@@ -72,6 +80,14 @@
- use_repo(maven, "j2b_maven")
- 
- bazel_dep(name = "rules_python", version = "1.7.0")
-+single_version_override(
-+    module_name = "rules_python",
-+    version = "1.7.0",
-+    patch_strip = 1,
-+    patches = [
-+        "//build:rules_python_patch_host_python.patch",
-+    ],
-+)
- 
- # Use custom remote_java_tools_windows with vc_redist .dll files due to https://github.com/bazelbuild/rules_java/issues/316
- http_archive = use_repo_rule("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
diff --git a/pkgs/applications/editors/jetbrains/patches/cc.patch b/pkgs/applications/editors/jetbrains/patches/cc.patch
new file mode 100644
index 000000000000..70f86baebc4b
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/cc.patch
@@ -0,0 +1,14 @@
+diff --git a/platform/build-scripts/bazel/.bazelrc b/platform/build-scripts/bazel/.bazelrc
+index 2b841ba02720..b615ee329514 100644
+--- a/platform/build-scripts/bazel/.bazelrc
++++ b/platform/build-scripts/bazel/.bazelrc
+@@ -87,7 +87,7 @@ common --enable_platform_specific_config
+ common --incompatible_enable_proto_toolchain_resolution
+ 
+ # Do not depend on external environment
+-common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1
++common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=0
+ common --action_env BAZEL_NO_APPLE_CPP_TOOLCHAIN=1
+ startup --noautodetect_server_javabase
+ 
+
diff --git a/pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch b/pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch
new file mode 100644
index 000000000000..219d208df00a
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch
@@ -0,0 +1,11 @@
+diff --git a/toolchain/cc_wrapper.sh.tpl b/toolchain/cc_wrapper.sh.tpl
+index f08eef4..7d4f42e 100644
+--- a/toolchain/cc_wrapper.sh.tpl
++++ b/toolchain/cc_wrapper.sh.tpl
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ #
+ # Copyright 2021 The Bazel Authors. All rights reserved.
+ #
+
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
deleted file mode 100644
index 49ce4a3f8137..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/jps-dynamic-deps-env-bash.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/build/jps_dynamic_deps_community.bzl
-+++ b/build/jps_dynamic_deps_community.bzl
-@@ -82,7 +82,7 @@
-         # proper quoting of the script path is important in the case of whitespace in the path, see https://ss64.com/nt/cmd.html
-         res = ctx.execute(["cmd.exe", "/c", '""%s""' % script], quiet = False)
-     else:
--        res = ctx.execute(["/bin/bash", script], quiet = False)
-+        res = ctx.execute(["@bashPath@", script], quiet = False)
- 
-     if res.return_code != 0:
-         fail("jps-to-bazel failed (%d): %s" % (res.return_code, res.stderr))
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
deleted file mode 100644
index 5401fb02891d..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/platform/build-scripts/bazel/jps-to-bazel.cmd
-+++ b/platform/build-scripts/bazel/jps-to-bazel.cmd
-@@ -9,7 +9,7 @@
- root="$script_dir/../../../.."
- 
- cd "$script_dir"
--exec /bin/bash "$root/bazel.cmd" run //:jps-to-bazel -- "$@"
-+exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=$root/repo_cache //:jps-to-bazel -- "$@"
- :CMDSCRIPT
- 
- pushd "%~dp0"
diff --git a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
deleted file mode 100644
index 40ac6d8dc227..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/build/jpsModelToBazelCommunityOnly.cmd
-+++ b/build/jpsModelToBazelCommunityOnly.cmd
-@@ -9,7 +9,7 @@
- 
- script_dir="$(cd "$(dirname "$0")"; pwd)"
- cd "$script_dir/../platform/build-scripts/bazel"
--exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
-+exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=../../../repo_cache  "$@" //:jps-to-bazel
- 
- :CMDSCRIPT
- 
-
diff --git a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch b/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
deleted file mode 100644
index 55dc780a16be..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/module-bazel.patch
+++ /dev/null
@@ -1,58 +0,0 @@
---- a/MODULE.bazel
-+++ b/MODULE.bazel
-@@ -11,6 +11,15 @@
-     url = "https://github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip",
- )
- bazel_dep(name = "rules_java", version = "9.3.0")
-+single_version_override(
-+    module_name = "rules_java",
-+    patch_strip = 1,
-+    patches = [
-+        "//build:rules_java_toolchains.patch",
-+        "//build:rules_java_stub.patch",
-+    ],
-+)
-+
- bazel_dep(name = "rules_jvm", version = "0.0.1")
- bazel_dep(name = "protobuf", version = "33.4")
- single_version_override(
-@@ -60,29 +69,18 @@
- 
- http_file = use_repo_rule("@bazel_tools//tools/build_defs/repo:http.bzl", "http_file")
- 
--bazel_dep(name = "toolchains_llvm", version = "1.6.0")
--single_version_override(
--    module_name = "toolchains_llvm",
--    patch_strip = 1,
--    patches = ["//build:toolchains_llvm-windows_support.patch"],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
--)
--
--llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
--llvm.toolchain(
--    name = "llvm_toolchain",
--    llvm_version = "20.1.3",
--)
--
--# No sysroot is wired as this MODULE.bazel is public
--
--use_repo(llvm, "llvm_toolchain", "llvm_toolchain_llvm")
--
--register_toolchains(
--    "@llvm_toolchain//:all",
--    dev_dependency = True,
--)  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
-+bazel_dep(name = "llvm", version = "0.7.0")
-+register_toolchains("@llvm//toolchain:all")
- 
- bazel_dep(name = "rules_python", version = "1.7.0")
-+single_version_override(
-+    module_name = "rules_python",
-+    version = "1.7.0",
-+    patch_strip = 1,
-+    patches = [
-+        "//build:rules_python_patch_host_python.patch",
-+    ],
-+)
- 
- kotlin_test_deps = use_repo_rule("//plugins/kotlin:kotlin_test_dependencies.bzl", "kotlin_test_deps")
- kotlin_test_deps(name = "kotlin_test_deps")
diff --git a/pkgs/applications/editors/jetbrains/patches/module.patch b/pkgs/applications/editors/jetbrains/patches/module.patch
new file mode 100644
index 000000000000..7768363e7595
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/module.patch
@@ -0,0 +1,117 @@
+diff --git a/MODULE.bazel b/MODULE.bazel
+index b9241a0a40a3..0316f02e5f80 100644
+--- a/MODULE.bazel
++++ b/MODULE.bazel
+@@ -11,6 +11,13 @@ archive_override(
+     url = "https://github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip",
+ )
+ bazel_dep(name = "rules_java", version = "9.3.0")
++single_version_override(
++    module_name = "rules_java",
++    patch_strip = 1,
++    patches = [
++        "//build:rules_java_stub.patch",
++    ],
++)
+ bazel_dep(name = "rules_jvm", version = "0.0.1")
+ bazel_dep(name = "protobuf", version = "33.4")
+ single_version_override(
+@@ -64,23 +71,30 @@ bazel_dep(name = "toolchains_llvm", version = "1.6.0")
+ single_version_override(
+     module_name = "toolchains_llvm",
+     patch_strip = 1,
+-    patches = ["//build:toolchains_llvm-windows_support.patch"],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
++    patches = [
++        "//build:toolchains_llvm-windows_support.patch",
++        "//build:cc_wrapper.patch",
++    ],  # Add Windows support, patch of https://github.com/bazel-contrib/toolchains_llvm/pull/642
+ )
+ 
+ llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+ llvm.toolchain(
+     name = "llvm_toolchain",
+     llvm_version = "20.1.3",
++    exec_os = "linux",
+ )
+ 
+-# No sysroot is wired as this MODULE.bazel is public
++llvm.sysroot(
++    name = "llvm_toolchain",
++    path = "@sysroot@", targets = ["linux-x86_64"]
++)
+ 
+ use_repo(llvm, "llvm_toolchain", "llvm_toolchain_llvm")
+ 
+-register_toolchains(
+-    "@llvm_toolchain//:all",
+-    dev_dependency = True,
+-)  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
++#register_toolchains(
++#    "@llvm_toolchain//:all",
++#    dev_dependency = True,
++#)  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+ 
+ bazel_dep(name = "rules_python", version = "1.7.0")
+ 
+diff --git a/common.bazelrc b/common.bazelrc
+index 424de6c2f315..f8214bb3dc00 100644
+--- a/common.bazelrc
++++ b/common.bazelrc
+@@ -113,7 +113,7 @@ common --incompatible_strict_action_env=true
+ common --experimental_platform_in_output_dir
+ 
+ # Do not depend on external environment
+-common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1
++common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=0
+ common --action_env BAZEL_NO_APPLE_CPP_TOOLCHAIN=1
+ startup --noautodetect_server_javabase
+ 
+diff --git a/platform/build-scripts/bazel/MODULE.bazel b/platform/build-scripts/bazel/MODULE.bazel
+index 662dfca6c526..af93186d7588 100644
+--- a/platform/build-scripts/bazel/MODULE.bazel
++++ b/platform/build-scripts/bazel/MODULE.bazel
+@@ -4,6 +4,13 @@ module(
+ )
+ 
+ bazel_dep(name = "rules_java", version = "9.3.0")
++single_version_override(
++    module_name = "rules_java",
++    patch_strip = 1,
++    patches = [
++        "//:build/rules_java_stub.patch",
++    ],
++)
+ bazel_dep(name = "rules_kotlin", version = "2.2.2")
+ archive_override(
+     module_name = "rules_kotlin",
+@@ -70,6 +77,30 @@ maven.install(
+     ],
+ )
+ use_repo(maven, "j2b_maven")
++#bazel_dep(name = "toolchains_llvm", version = "1.6.0")
++#single_version_override(
++#    module_name = "toolchains_llvm",
++#    patch_strip = 1,
++#    patches = [
++#        "//:build/cc_wrapper.patch",
++#    ],
++#)
++
++#llvm = use_extension("@toolchains_llvm//toolchain/extensions:llvm.bzl", "llvm", dev_dependency = True)  # `dev_dependency = True` to avoid leaking the extension in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
++#llvm.toolchain(
++#    name = "llvm_toolchain",
++#    llvm_version = "20.1.3",
++#    exec_os = "linux",
++#)
++
++# No sysroot is wired as this MODULE.bazel is public
++
++#use_repo(llvm, "llvm_toolchain", "llvm_toolchain_llvm")
++
++#register_toolchains(
++#    "@llvm_toolchain//:all",
++#    dev_dependency = True,
++#)  # `dev_dependency = True` to avoid registering toolchains in modules using that module, see https://github.com/bazel-contrib/toolchains_llvm/issues/569
+ 
+ bazel_dep(name = "rules_python", version = "1.7.0")
+
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
index c0ed7d557c6a..488ad26cad41 100644
--- a/pkgs/applications/editors/jetbrains/patches/no-download.patch
+++ b/pkgs/applications/editors/jetbrains/patches/no-download.patch
@@ -59,15 +59,25 @@
      return jdkHome
 --- a/platform/build-scripts/src/org/jetbrains/intellij/build/LinuxDistributionCustomizer.kt
 +++ b/platform/build-scripts/src/org/jetbrains/intellij/build/LinuxDistributionCustomizer.kt
-@@ -62,7 +62,7 @@
+@@ -71,7 +71,7 @@
    /**
-    * If `true`, a separate `*[org.jetbrains.intellij.build.impl.LinuxDistributionBuilder.NO_RUNTIME_SUFFIX].tar.gz` artifact without a runtime will be produced.
+    * If `true`, a separate `*[org.jetbrains.intellij.build.impl.NO_RUNTIME_SUFFIX].tar.gz` artifact without a runtime will be produced.
     */
 -  var buildArtifactWithoutRuntime: Boolean = false
 +  var buildArtifactWithoutRuntime: Boolean = true
  
    /**
-    * Set both properties if a .snap package should be produced.
+    * Add an instance of [LinuxDistributionCustomizer.Snap] if a .snap package should be produced.
+@@ -215,7 +215,7 @@
+   /**
+    * If `true`, a separate `*[org.jetbrains.intellij.build.impl.NO_RUNTIME_SUFFIX].tar.gz` artifact without a runtime will be produced.
+    */
+-  var buildArtifactWithoutRuntime: Boolean = false
++  var buildArtifactWithoutRuntime: Boolean = true
+ 
+   @Deprecated(message = "IJI-2568", replaceWith = ReplaceWith("snaps += Snap(name = value, description = TODO())"))
+   var snapName: String? = null
+
 --- a/platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt
 +++ b/platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt
 @@ -70,7 +70,7 @@
diff --git a/pkgs/applications/editors/jetbrains/patches/package.nix b/pkgs/applications/editors/jetbrains/patches/package.nix
new file mode 100644
index 000000000000..dcd3df8030d8
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/package.nix
@@ -0,0 +1,175 @@
+{
+  bazel_8,
+  binutils, coreutils,
+  lib,
+  bash,
+  curl,
+  cacert,
+  stdenv,
+  glibc,
+  zlib,
+  callPackage,
+  replaceVars,
+  fetchFromGitHub,
+  jdk_headless,
+  libxi,
+  libxtst,
+  alsa-lib,
+  libxrender,
+  libxcrypt-legacy,
+  xz,
+  ncurses,
+  libxml2_13,
+  libpanel,
+  python3,
+  breakpointHook,
+}:
+
+let
+  bazelPackage = callPackage ../../ba/bazel_8/build-support/bazelPackage.nix { };
+  inherit (callPackage ../../ba/bazel_8/build-support/patching.nix { }) addFilePatch;
+  srcA = fetchFromGitHub {
+    owner = "JetBrains";
+    repo = "android";
+    rev = "0cb3726fa10c2bfa19b6fa5fa65e10112056c17e"; # idea/2026.1
+    sha256 = "sha256-xwxtfZPWTXnqDoonAuBG2xXedUbIOf7PFlbaUltJAuA=";
+  };
+  src = fetchFromGitHub {
+    owner = "JetBrains";
+    repo = "intellij-community";
+    rev = "idea/2026.10f5a4dc177b4ca539e11b669959f7"; # idea/2026.1
+    sha256 = "sha256-G8t0BJLbamkFpgGGYn35diEhCuGQtEw5QFUaVeWUXiI=";
+  };
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "53ab98c7cdc3d05be2239efe56a35367dcb6a091";
+    sha256 = "sha256-LJ+LUex5zqi79Goku7ELlul286x8onZtIGNwcn7ZN5c=";
+  };
+  commandArgs = [
+    "--lockfile_mode=off"
+#    "--spawn_strategy=standalone" # TODO: investigate, something around /bin/sh in bazel sandbox?
+    "--sandbox_debug" # TODO: remove
+    "--verbose_failures"
+    #"--incompatible_strict_action_env=false" # TODO: why is this needed for action_env to take effect?
+    #"--action_env=LD_LIBRARY_PATH=${lib.makeLibraryPath [ zlib ]}"
+    #"--action_env=PATH=${lib.makeBinPath [ binutils stdenv.cc bash coreutils ]}"
+    # TODO: remove in newer versions of idea-oss, where nested bazel isn't called or doesn't use java during fetch phase
+#    "--extra_toolchains=@@rules_java++toolchains+local_jdk//:all"
+#    "--tool_java_runtime_version=local_jdk_21"
+#    "--java_runtime_version=local_jdk_21"
+
+    "--features=-module_maps" "--host_features=-module_maps"
+#    "--cxxopt=-isystem"
+#    "--cxxopt=${lib.getDev stdenv.cc.cc}/include/c++/v1"
+#    "--host_cxxopt=-isystem"
+#    "--host_cxxopt=${lib.getDev stdenv.cc.cc}/include/c++/v1"
+  ];
+in
+bazelPackage {
+  inherit src registry;
+  inherit commandArgs;
+  autoPatchelfIgnoreMissingDeps = [ "libpython3.10.so.1.0" ];
+  bazel = bazel_8;
+  buildInputs = [
+    zlib
+    stdenv.cc
+    libxi
+    libxtst
+    alsa-lib
+    libxrender
+    libxcrypt-legacy
+    xz
+    ncurses
+    libxml2_13
+    libpanel
+    python3
+  ];
+  targets = [
+    "@community//build:i_build_target"
+  ];
+  name = "idea-oss-via-bazel";
+  nativeBuildInputs = [
+    stdenv.cc
+    bash
+    breakpointHook # TODO: remove
+  ];
+  postUnpack = ''
+    ln -s ${srcA} "$sourceRoot/android"
+  '';
+  patches = [
+    (replaceVars ./module.patch { sysroot = lib.getDev stdenv.cc.libc; })
+    (addFilePatch {
+      path = "b/build/rules_java_stub.patch";
+      file = replaceVars ./rules_java_stub.patch { bash = lib.getExe bash; };
+    })
+    (addFilePatch {
+      path = "b/platform/build-scripts/bazel/build/rules_java_stub.patch";
+      file = replaceVars ./rules_java_stub.patch { bash = lib.getExe bash; };
+    })
+    ./cc.patch
+    (addFilePatch {
+      path = "b/build/cc_wrapper.patch";
+      file = replaceVars ./cc_wrapper.patch { bash = lib.getExe bash; };
+    })
+    (addFilePatch {
+      # TODO: remove with newer idea-oss not using nested bazel for fetch phase
+      path = "b/platform/build-scripts/bazel/build/cc_wrapper.patch";
+      file = replaceVars ./cc_wrapper.patch { bash = lib.getExe bash; };
+    })
+    #./llvm.patch
+    (replaceVars ./bash.patch { bash = lib.getExe bash; })
+    (replaceVars ./bazel.patch {
+      bazel = lib.getExe bazel_8;
+      commandArgs = lib.concatStringsSep " " (commandArgs ++ ["--registry=file://${registry}"]);
+    })
+  ];
+  autoPatchelfVendorDirs = [
+    "toolchains_llvm++llvm+llvm_toolchain_llvm"
+    "rules_python++python+python_3_11_x86_64-unknown-linux-gnu"
+    "rules_java++toolchains+remote_java_tools_linux"
+    "+jbr_toolchains+remotejbr21_linux"
+    "rules_java++toolchains+remotejdk25_linux"
+  ];
+  bazelPreBuild = ''
+    # just in case there's no newline at the end of file
+    echo >> platform/build-scripts/bazel/.bazelrc
+    # covered by patch
+    # echo "common ${builtins.concatStringsSep " " commandArgs}" >> platform/build-scripts/bazel/.bazelrc
+    # echo "common --registry=file://${registry}" >> platform/build-scripts/bazel/.bazelrc
+
+    # remote jdk won't work unpatched for repo fetching phase in nested bazel call
+    echo "run --extra_toolchains=@@rules_java++toolchains+local_jdk//:all --tool_java_runtime_version=local_jdk_21 --java_runtime_version=local_jdk_21" >> platform/build-scripts/bazel/.bazelrc
+
+    # TODO: tricky decision to make, for read flow nested bazel should see it, but for population flow
+    #       there's 2 bazel invocations sharing those dirs - is it safe? Or at least when deps&patches&options are the same?
+    # TODO: repo_cache&vendor_dir location being the same for read&populate flows might change in future?
+    [ -d repo_cache ] && echo "common --repository_cache=../../../repo_cache" >> platform/build-scripts/bazel/.bazelrc
+    [ -d vendor_dir ] && echo "common --vendor_dir=../../../vendor_dir" >> platform/build-scripts/bazel/.bazelrc
+  '';
+  installPhase = ''
+    # TODO:
+    # - export SOURCE_DATE_EPOCH=1775948377 or some other recent time to make installer happy, or patch it
+    # - apply bazel options, maybe create a helper for that and/or set via helper bazelrc file in general
+    # - fix downloading of extra artifacts by installer
+    # - nix patching for downloaded artifacts
+    # - select os&arch? Or maybe auto works ok?
+    ${bazel_8}/bin/bazel run --registry=file://${registry} --repository_cache=repo_cache --vendor_dir=vendor_dir ${builtins.concatStringsSep " " commandArgs} @community//build:i_build_target -- -Dintellij.build.target.os=linux -Dintellij.build.target.arch=x64 intellij_community
+    # TODO: collect the results
+    mkdir -p $out
+    cp -r idea-oss $out/
+  '';
+  env = {
+    USE_BAZEL_VERSION = bazel_8.version;
+    # TODO: remove in newer versions of idea-oss, where nested bazel isn't called or doesn't use java during fetch phase
+    JAVA_HOME = jdk_headless.home;
+  };
+  bazelRepoCacheFOD = {
+    outputHash =
+      {
+        x86_64-linux = "sha256-EVsuIUj8rCBEkk6ZIAjEiRvJ9N7LVwxzBVtOv/OiFxU=";
+      }
+      .${stdenv.hostPlatform.system};
+    outputHashAlgo = "sha256";
+  };
+}
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
index 2ed0d78f538e..d531890b5981 100644
--- a/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
+++ b/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
@@ -2,7 +2,47 @@
 +++ b/java/bazel/rules/java_stub_template.txt
 @@ -1,4 +1,4 @@
 -#!/usr/bin/env bash
-+#!@bashPath@
++#!@bash@
  # Copyright 2014 The Bazel Authors. All rights reserved.
  #
  # Licensed under the Apache License, Version 2.0 (the "License");
+diff --git a/toolchains/BUILD b/toolchains/BUILD
+index 0f3ef2b..1f51353 100644
+--- a/toolchains/BUILD
++++ b/toolchains/BUILD
+@@ -199,7 +199,7 @@ cc_library(
+ 
+ alias(
+     name = "ijar",
+-    actual = ":ijar_prebuilt_binary_or_cc_binary",
++    actual = "@remote_java_tools//:ijar_cc_binary",
+ )
+ 
+ alias(
+@@ -227,7 +227,7 @@ alias(
+ 
+ alias(
+     name = "singlejar",
+-    actual = ":singlejar_prebuilt_or_cc_binary",
++    actual = "@remote_java_tools//:singlejar_cc_bin",
+ )
+ 
+ alias(
+@@ -283,7 +283,7 @@ alias(
+ 
+ alias(
+     name = "turbine_direct",
+-    actual = ":turbine_direct_graal_or_java",
++    actual = "@remote_java_tools//:TurbineDirect",
+ )
+ 
+ alias(
+@@ -387,7 +387,7 @@ RELEASES = (8, 9, 10, 11, 17, 21, 25)
+ 
+ default_java_toolchain(
+     name = "prebuilt_toolchain",
+-    configuration = PREBUILT_TOOLCHAIN_CONFIGURATION,
++    configuration = DEFAULT_TOOLCHAIN_CONFIGURATION,
+     toolchain_definition = False,
+ )
+
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
deleted file mode 100644
index 344c579d29f3..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/rules_java_toolchains.patch
+++ /dev/null
@@ -1,130 +0,0 @@
---- a/toolchains/BUILD
-+++ b/toolchains/BUILD
-@@ -199,114 +199,22 @@
- 
- alias(
-     name = "ijar",
--    actual = ":ijar_prebuilt_binary_or_cc_binary",
--)
--
--alias(
--    name = "ijar_prebuilt_binary_or_cc_binary",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":ijar_prebuilt_binary_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":ijar_prebuilt_binary_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":ijar_prebuilt_binary_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":ijar_prebuilt_binary_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":ijar_prebuilt_binary_windows",
--        "//conditions:default": "@remote_java_tools//:ijar_cc_binary",
--    }),
--)
--
--alias(
--    name = "ijar_prebuilt_binary",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":ijar_prebuilt_binary_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":ijar_prebuilt_binary_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":ijar_prebuilt_binary_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": "ijar_prebuilt_binary_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":ijar_prebuilt_binary_windows",
--    }),
-+    actual = "@remote_java_tools//:ijar_cc_binary",
- )
- 
- alias(
-     name = "singlejar",
--    actual = ":singlejar_prebuilt_or_cc_binary",
--)
--
--alias(
--    name = "singlejar_prebuilt_or_cc_binary",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_singlejar_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_singlejar_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_singlejar_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_singlejar_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":prebuilt_singlejar_windows",
--        "//conditions:default": "@remote_java_tools//:singlejar_cc_bin",
--    }),
--)
--
--alias(
--    name = "prebuilt_singlejar",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_singlejar_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_singlejar_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_singlejar_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_singlejar_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":prebuilt_singlejar_windows",
--    }),
-+    actual = "@remote_java_tools//:singlejar_cc_bin",
- )
- 
- alias(
-     name = "one_version",
--    actual = ":one_version_prebuilt_or_cc_binary",
--)
--
--alias(
--    name = "one_version_prebuilt_or_cc_binary",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_one_version_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_one_version_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_one_version_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_one_version_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":prebuilt_one_version_windows",
--        "//conditions:default": "@remote_java_tools//:one_version_cc_bin",
--    }),
--)
--
--alias(
--    name = "prebuilt_one_version",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":prebuilt_one_version_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":prebuilt_one_version_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":prebuilt_one_version_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":prebuilt_one_version_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":prebuilt_one_version_windows",
--    }),
-+    actual = "@remote_java_tools//:one_version_cc_bin",
- )
- 
- alias(
-     name = "turbine_direct",
--    actual = ":turbine_direct_graal_or_java",
--)
--
--alias(
--    name = "turbine_direct_graal_or_java",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":turbine_direct_graal_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":turbine_direct_graal_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":turbine_direct_graal_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":turbine_direct_graal_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":turbine_direct_graal_windows",
--        "//conditions:default": "@remote_java_tools//:TurbineDirect",
--    }),
--)
--
--alias(
--    name = "turbine_direct_graal",
--    actual = select({
--        "@bazel_tools//src/conditions:darwin_arm64": ":turbine_direct_graal_darwin_arm64",
--        "@bazel_tools//src/conditions:darwin_x86_64": ":turbine_direct_graal_darwin_x86_64",
--        "@bazel_tools//src/conditions:linux_x86_64": ":turbine_direct_graal_linux",
--        "@bazel_tools//src/conditions:linux_aarch64": ":turbine_direct_graal_linux_aarch64",
--        "@bazel_tools//src/conditions:windows": ":turbine_direct_graal_windows",
--    }),
-+    actual = "@remote_java_tools//:TurbineDirect",
- )
- 
- string_setting(
-@@ -387,7 +295,7 @@
- 
- default_java_toolchain(
-     name = "prebuilt_toolchain",
--    configuration = PREBUILT_TOOLCHAIN_CONFIGURATION,
-+    configuration = DEFAULT_TOOLCHAIN_CONFIGURATION,
-     toolchain_definition = False,
- )
- 
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch b/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch
deleted file mode 100644
index 57c425cbe04c..000000000000
--- a/pkgs/applications/editors/jetbrains/patches/rules_python_patch_host_python.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-# Run patchelf on the used Python libraries
---- a/python/private/toolchains_repo.bzl
-+++ b/python/private/toolchains_repo.bzl
-@@ -363,6 +363,16 @@
-     )
-     python_tester = rctx.path("python_tester.py")
-     rctx.file(python_tester, python_tester_contents)
-+    repo_utils.execute_checked(
-+        rctx,
-+        op = "NixPatchelf",
-+        arguments = [
-+            "@patchelf@",
-+            "--set-interpreter",
-+            "@dynamicLinker@",
-+            rctx.path(python_binary)
-+        ],
-+    )
-     repo_utils.execute_checked(
-         rctx,
-         op = "CheckHostInterpreter",
diff --git a/pkgs/applications/editors/jetbrains/source/bazel.nix b/pkgs/applications/editors/jetbrains/source/bazel.nix
index bc10853c6cfa..000259d3a8a2 100644
--- a/pkgs/applications/editors/jetbrains/source/bazel.nix
+++ b/pkgs/applications/editors/jetbrains/source/bazel.nix
@@ -51,6 +51,8 @@ in
       # Currently not available through top-level - is potentially pending to be rolled back into `buildBazelPackage`.
       package = callPackage ../../../../by-name/ba/bazel_8/build-support/bazelPackage.nix { };
       derivation = callPackage ../../../../by-name/ba/bazel_8/build-support/bazelDerivation.nix { };
+      addFilePatch =
+        (callPackage ../../../../by-name/ba/bazel_8/build-support/patching.nix { }).addFilePatch;
     };
   }
 )
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index cc67f9e3885f..598670f8caf1 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -1,3 +1,4 @@
+# TODO: This is currently only supported for x86_64-linux
 # TODO: Remove unused inputs & patches, etc.
 {
   fetchFromGitHub,
@@ -14,12 +15,19 @@
   gcc,
   which,
   patchelf,
+  zlib,
+  libxi,
+  libxtst,
+  alsa-lib,
+  libxrender,
+  libxcrypt-legacy,
+  xz,
+  ncurses,
+  libxml2_13,
+  libpanel,
+  python3,
   # TODO REMOVE
   breakpointHook,
-  # TODO REMOVE
-  strace,
-  # TODO REMOVE
-  vim,
 
   ant,
   cmake,
@@ -46,23 +54,24 @@
   kotlin-jps-plugin,
 }:
 let
-  bazel = callPackage ./bazel.nix { };
+  # The build number with the patch part removed. This is required for the build, since the build appends a patch part itself for plugins, otherwise
+  # they fail with an invalid semver version ("The plugin build number 261.25134.95.20260601 is expected to match the Semantic Versioning")
+  buildNumberMinor = builtins.concatStringsSep "." (lib.init (lib.splitString "." buildNumber));
 
+  bazel = callPackage ./bazel.nix { };
   # If the build fails, try bumping up the registry commit.
   bazelRegistry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
-    rev = "f1d6000991e45176b121b6ca35b6bf5e24fa9a26";
-    hash = "sha256-cAEpCekXY4kT/Y4Un79yyRI3VQUj3NhfF5YCXG1T6qM=";
+    rev = "3934afcc4a205b64b528d15612affb3c28a5ad93";
+    hash = "sha256-fU8h6Nu0UJgj0gU+5tH8C3l/RpKHSmZm377rQvJd1jw=";
   };
 
   localJdkVersion = "local_jdk_21";
   bazelArgs = [
-    #"--verbose_failures"
-    #"--sandbox_debug"
-    "--enable_bzlmod"
-    "--extra_toolchains=@@rules_java++toolchains+local_jdk//:all"
-    # more flags are patched into the bazelrc files below
+    "--lockfile_mode=off"
+    "--features=-module_maps"
+    "--host_features=-module_maps"
   ];
 
   jbr = jetbrains.jdk-no-jcef-21;
@@ -81,52 +90,6 @@ let
     hash = androidHash;
   };
 
-  javaStubPatch = (
-    replaceVars ../patches/rules_java_stub.patch {
-      bashPath = lib.getExe bash;
-    }
-  );
-
-  pythonPatchelfPatch = (
-    replaceVars ../patches/rules_python_patch_host_python.patch {
-      patchelf = lib.getExe patchelf;
-      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
-    }
-  );
-
-  src = runCommand "intellij-community-source" { } ''
-    cp -r ${ideaSrc} $out
-    chmod +w -R $out
-    cp -r ${androidSrc} $out/android
-
-    # -- Patches for the Bazel build process
-    # Enable detection of the CPP toolchain
-    substituteInPlace $out/common.bazelrc --replace-fail "common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1" ""
-    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "common --action_env BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1" ""
-
-    # Switch to local JDK (JBR)
-    substituteInPlace $out/common.bazelrc --replace-fail "common --tool_java_runtime_version=remotejbr_21" "common --tool_java_runtime_version=${localJdkVersion}"
-    substituteInPlace $out/common.bazelrc --replace-fail "common --java_runtime_version=remotejbr_21" "common --java_runtime_version=${localJdkVersion}"
-    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "build --tool_java_runtime_version=remotejdk_21" "build --tool_java_runtime_version=${localJdkVersion}"
-    substituteInPlace $out/platform/build-scripts/bazel/.bazelrc --replace-fail "build --java_runtime_version=remotejdk_21" "build --java_runtime_version=${localJdkVersion}"
-
-    # Patch the version number (remove JetBrains/ prefix)
-    substituteInPlace $out/.bazelversion --replace-fail "JetBrains/" ""
-    substituteInPlace $out/platform/build-scripts/bazel/.bazelversion --replace-fail "JetBrains/" ""
-
-    # Build java tools from source - see https://github.com/tweag/rules_nixpkgs/issues/690
-    cp ${../patches/rules_java_toolchains.patch} $out/build/rules_java_toolchains.patch
-    cp ${../patches/rules_java_toolchains.patch} $out/platform/build-scripts/bazel/build/rules_java_toolchains.patch
-    # Fix /usr/bin/env usage in the Java stub
-    cp ${javaStubPatch} $out/build/rules_java_stub.patch
-    cp ${javaStubPatch} $out/platform/build-scripts/bazel/build/rules_java_stub.patch
-    # Patch precompiled Python toolchain
-    cp ${pythonPatchelfPatch} $out/build/rules_python_patch_host_python.patch
-    cp ${pythonPatchelfPatch} $out/platform/build-scripts/bazel/build/rules_python_patch_host_python.patch
-    # patches are added to MODULE.bazel files in the patches section. - BUILD.bazel file needed to be appliable
-    touch $out/platform/build-scripts/bazel/build/BUILD.bazel
-  '';
-
   libdbusmenu-jb = libdbusmenu.overrideAttrs (old: {
     version = "jetbrains-fork";
     src = fetchFromGitHub {
@@ -160,8 +123,8 @@ let
       libx11
       libdbusmenu
     ];
-    inherit src;
-    sourceRoot = "${src.name}/native/LinuxGlobalMenu";
+    src = ideaSrc;
+    sourceRoot = "${ideaSrc.name}/native/LinuxGlobalMenu";
     patches = [ ../patches/libdbm-headers.patch ];
     postPatch = ''
       # Fix the build with CMake 4.
@@ -183,8 +146,8 @@ let
   restarter = rustPlatform.buildRustPackage {
     pname = "restarter";
     version = buildNumber;
-    inherit src;
-    sourceRoot = "${src.name}/native/restarter";
+    src = ideaSrc;
+    sourceRoot = "${ideaSrc.name}/native/restarter";
 
     cargoHash = restarterHash;
 
@@ -195,134 +158,117 @@ let
     ];
   };
 
-  artefactsJson = lib.importJSON mvnDeps;
+  # These maven artifacts are downloaded by the JPS installer and not provided via Bazel (or at least JPS doesn't pick them up). This is probably a bug in the installer
+  # and hopefully something JetBrains will fix, we optimistically asume so. If this doesn't hold true, we might want to revert to pre-fetching all Maven artifacts ourselves
+  # instead of maintaining this manual list here. See state before the PR that introduced this change for reference for the automated maven fetching.
+  artefacts = [
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/apache/maven/archetype/archetype-catalog/2.2/archetype-catalog-2.2.jar";
+      hash = "sha256-ES4G5qzBQFrTulGEQug10dQnWO8x8Lu9syqh4VoX0Q8=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/apache/maven/shared/maven-dependency-tree/1.2/maven-dependency-tree-1.2.jar";
+      hash = "sha256-27jFPMwLFqndg3DW595jECRoyu2sHl+i60GDGaaHUpM=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/sonatype/nexus/nexus-indexer-artifact/1.0.1/nexus-indexer-artifact-1.0.1.jar";
+      hash = "sha256-FxA1dAMi+WvYwVXPtgUJYt1h15dqSUwKrG1Gs8gxdMQ=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/apache/lucene/lucene-core/2.4.1/lucene-core-2.4.1.jar";
+      hash = "sha256-uF1sKmtMKekPp8XZSyH+eW+caFeHAmi1aQR2USa65xg=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/apache/maven/archetype/archetype-descriptor/2.2/archetype-descriptor-2.2.jar";
+      hash = "sha256-Fi/wzIBEUwfeBfXgzpwBTozSLPvS7WEK45gG5FksUlU=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/apache/maven/archetype/archetype-common/2.2/archetype-common-2.2.jar";
+      hash = "sha256-OgCngVeoL/93gzR2QlVkJYUSdEPgs9pWvNtvig+RAiA=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "org/sonatype/nexus/nexus-indexer/3.0.4/nexus-indexer-3.0.4.jar";
+      hash = "sha256-nUOijQdYkU/c6iikNmAawm0Go7VdKDu2vgMhzNNjGlg=";
+    }
+    {
+      repo = "repo.maven.apache.org/maven2";
+      path = "com/fasterxml/jackson/core/jackson-core/2.19.0/jackson-core-2.19.0.jar";
+      hash = "sha256-2o6Fm6yUh0UoEWol8gxoVg5Ch6y/J2KHEbik+WsChDA=";
+    }
+  ];
   mkRepoEntry = entry: {
     name = ".m2/repository/" + entry.path;
     path = fetchurl {
-      urls = lib.concatMap (url: [
-        "https://cache-redirector.jetbrains.com/${url}/${entry.url}"
-        "https://${url}/${entry.url}"
-      ]) repositories;
+      urls = [
+        "https://cache-redirector.jetbrains.com/${entry.repo}/${entry.path}"
+        "https://${entry.repo}/${entry.path}"
+      ];
       # Do not try to retry 4xx errors
       curlOptsList = [ "--no-retry-all-errors" ];
-      sha256 = entry.hash;
+      hash = entry.hash;
     };
   };
-  mvnRepo = linkFarm "intellij-deps" (map mkRepoEntry artefactsJson);
-
-  kotlin-jps-plugin-classpath =
-    let
-      repoBaseUrl = "packages.jetbrains.team/maven/p/ij/intellij-dependencies";
-      repoUrls = [
-        "https://cache-redirector.jetbrains.com/${repoBaseUrl}"
-        "https://${repoBaseUrl}"
-      ];
-      groupId = "org/jetbrains/kotlin";
-      artefactId = "kotlin-jps-plugin-classpath";
-      version = kotlin-jps-plugin.version;
-    in
-    fetchurl {
-      urls = map (
-        url:
-        lib.concatStringsSep "/" [
-          url
-          groupId
-          artefactId
-          version
-          "${artefactId}-${version}.jar"
-        ]
-      ) repoUrls;
-      hash = kotlin-jps-plugin.hash;
-    };
+  mvnRepo = linkFarm "intellij-jps-deps" (map mkRepoEntry artefacts);
+
+  xplat-launcher = fetchzip {
+    urls = [
+      "https://cache-redirector.jetbrains.com/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
+      "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
+    ];
+    hash = "sha256-ttrQZUbBvvyH1BSVt1yWOoD82WwRi/hkoRfrsdCjwTA=";
+    stripRoot = false;
+  };
 
   bazelTarget =
     if buildType == "pycharm" then
       "@community//python/build:i_build_target"
     else
       "//build:i_build_target";
-
-  # TODO: pass in
   bazelRepoCacheFODHashes =
     if buildType == "pycharm" then
       {
-        aarch64-linux = ""; # TODO
-        x86_64-linux = ""; # TODO
+        x86_64-linux = "sha256-Jk2kFih5G4xU4IRNXKKYf5Gqus2RmMI07zhMk3tXBx8=";
       }
     else
       {
-        aarch64-linux = ""; # TODO
-        x86_64-linux = "sha256-ZPUd0xFC3Jlkmien9vBdw5tCHgfwvd6q/fulXOrl+2s=";
+        x86_64-linux = "sha256-tTlUP8DcSS2lemXtDIu4QTcvi65PAM0FaU5i8XCKY7Q=";
       };
 
-  xplat-launcher = fetchzip {
-    urls = [
-      "https://cache-redirector.jetbrains.com/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
-      "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
-    ];
-    hash = "sha256-ttrQZUbBvvyH1BSVt1yWOoD82WwRi/hkoRfrsdCjwTA=";
-    stripRoot = false;
-  };
-
-  patches = [
-    ../patches/module-bazel.patch
-    ../patches/build-scripts-module-bazel.patch
-    (replaceVars ../patches/jps-dynamic-deps-env-bash.patch {
-      bashPath = lib.getExe bash;
-    })
-    (replaceVars ../patches/jpsModelToBazelCommunityOnly-env-bash.patch {
-      bazelRunArgs = lib.join " " bazelArgs;
-      registry = bazelRegistry;
-    })
-    (replaceVars ../patches/jps-to-bazel-env-bash.patch {
-      bazelRunArgs = lib.join " " bazelArgs;
-      registry = bazelRegistry;
-    })
-  ];
-
-  refreshedLockfile = bazel.derivation {
-    inherit version;
-    name = "intellij-community-lockfile";
-
-    inherit src patches;
-
-    bazel = bazel;
-    targets = [ ];
-    registry = bazelRegistry;
-
-    commandArgs = [ "--lockfile_mode=refresh" ];
-    command = "mod deps";
-
-    installPhase = ''
-      cp MODULE.bazel.lock $out
-    '';
-
-    outputHash = "sha256-io00dmNl6f7ywoo4mrEdzrzdmdy5qrLDX2LalpdpKfU=";
-    outputHashAlgo = "sha256";
-
-  };
-
   pname = "${buildType}-oss";
 
 in
 bazel.package {
   inherit version;
   name = "${pname}-${version}.tar.gz";
-
-  inherit src patches;
+  src = ideaSrc;
+
+  # TODO: Remove
+  buildInputs = [
+    zlib
+    stdenv.cc
+    libxi
+    libxtst
+    alsa-lib
+    libxrender
+    libxcrypt-legacy
+    xz
+    ncurses
+    libxml2_13
+    libpanel
+    python3
+  ];
 
   nativeBuildInputs = [
-    p7zip
-    jbr
-    bazel
-    gcc
-    which
-    # TODO: Remove
-    breakpointHook
-    # TODO: Remove
-    strace
-    # TODO: Remove
-    vim
-    autoPatchelfHook
+    stdenv.cc
+    bash
+    breakpointHook # TODO: Remove
   ];
 
   bazel = bazel;
@@ -330,85 +276,125 @@ bazel.package {
   registry = bazelRegistry;
   commandArgs = bazelArgs;
 
-  #patches = [
-  #../patches/no-download.patch
-  #../patches/disable-sbom-generation.patch
-  #../patches/bump-jackson-core-in-source.patch
-  #];
-
-  # Regarding brokenPlugins.json:
-  #  We provide an empty brokenPlugins.json because the original file is 2.8 MB in size and can't be reliably
-  #  downloaded without hash changes. The file is not important for the IDEs to function properly.
-  #postPatch = ''
-  #  cp ${restarter}/bin/restarter bin/linux/amd64/restarter
-  #  cp ${fsnotifier}/bin/fsnotifier bin/linux/amd64/fsnotifier
-  #  cp ${libdbm}/lib/libdbm.so bin/linux/amd64/libdbm.so
-  #
-  #  substituteInPlace \
-  #    platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
-  #    --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}' \
-  #    --replace-fail 'KOTLIN_PATH_HERE' '${kotlin'}'
-  #  substituteInPlace \
-  #    platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt \
-  #    --replace-fail 'JDK_PATH_HERE' '${jbr}/lib/openjdk'
-  #  substituteInPlace \
-  #    platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt \
-  #    --replace-fail 'BROKEN_PLUGINS_HERE' '${./brokenPlugins.json}'
-  #  substituteInPlace \
-  #    platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt \
-  #    --replace-fail 'XPLAT_LAUNCHER_PREBUILT_PATH_HERE' '${xplat-launcher}'
-  #  substituteInPlace \
-  #    build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt \
-  #    --replace-fail 'MAVEN_REPO_HERE' '${mvnRepo}/.m2/repository/' \
-  #    --replace-fail 'MAVEN_PATH_HERE' '${maven}/maven'
-  #
-  #  echo '${buildNumber}.SNAPSHOT' > build.txt
-  #'';
-
-  #configurePhase = ''
-  #  runHook preConfigure
-  #
-  #  ln -s "$repo"/.m2 ../.m2
-  #  export JPS_BOOTSTRAP_COMMUNITY_HOME="$PWD"
-  #  jps-bootstrap \
-  #    -Dbuild.number=${buildNumber} \
-  #    -Djps.kotlin.home=${kotlin'} \
-  #    -Dintellij.build.target.os=linux \
-  #    -Dintellij.build.target.arch=x64 \
-  #    -Dintellij.build.skip.build.steps=mac_artifacts,mac_dmg,mac_sit,windows_exe_installer,windows_sign,repair_utility_bundle_step,sources_archive \
-  #    -Dintellij.build.unix.snaps=false \
-  #    --java-argfile-target=java_argfile \
-  #    "$PWD" \
-  #    ${targetClass} \
-  #    ${targetName}
-  #
-  #  runHook postConfigure
-  #'';
+  postUnpack = ''
+    ln -s ${androidSrc} "$sourceRoot/android"
+  '';
+
+  patches = [
+    ## BAZEL
+    (replaceVars ../patches/module.patch { sysroot = lib.getDev stdenv.cc.libc; })
+    (bazel.addFilePatch {
+      path = "b/build/rules_java_stub.patch";
+      file = replaceVars ../patches/rules_java_stub.patch { bash = lib.getExe bash; };
+    })
+    (bazel.addFilePatch {
+      path = "b/platform/build-scripts/bazel/build/rules_java_stub.patch";
+      file = replaceVars ../patches/rules_java_stub.patch { bash = lib.getExe bash; };
+    })
+    ../patches/cc.patch
+    (bazel.addFilePatch {
+      path = "b/build/cc_wrapper.patch";
+      file = replaceVars ../patches/cc_wrapper.patch { bash = lib.getExe bash; };
+    })
+    (bazel.addFilePatch {
+      # TODO: remove with newer idea-oss not using nested bazel for fetch phase
+      path = "b/platform/build-scripts/bazel/build/cc_wrapper.patch";
+      file = replaceVars ../patches/cc_wrapper.patch { bash = lib.getExe bash; };
+    })
+    (replaceVars ../patches/bash.patch { bash = lib.getExe bash; })
+    (replaceVars ../patches/bazel.patch {
+      bazel = lib.getExe bazel;
+      commandArgs = lib.concatStringsSep " " (bazelArgs ++ [ "--registry=file://${bazelRegistry}" ]);
+    })
+    ## INSTALLER
+    ../patches/no-download.patch
+    ../patches/disable-sbom-generation.patch
+    ../patches/bump-jackson-core-in-source.patch
+  ];
+
+  autoPatchelfVendorDirs = [
+    "toolchains_llvm++llvm+llvm_toolchain_llvm"
+    "rules_python++python+python_3_11_x86_64-unknown-linux-gnu"
+    "rules_java++toolchains+remote_java_tools_linux"
+    "+jbr_toolchains+remotejbr21_linux"
+    "rules_java++toolchains+remotejdk25_linux"
+  ];
 
   bazelPreBuild = ''
-    cp ${refreshedLockfile} MODULE.bazel.lock
+    ## BAZEL PATCHES
+    # Patch the version number (remove JetBrains/ prefix)
+    substituteInPlace .bazelversion --replace-fail "JetBrains/" ""
+    substituteInPlace platform/build-scripts/bazel/.bazelversion --replace-fail "JetBrains/" ""
+
+    # just in case there's no newline at the end of file
+    echo >> platform/build-scripts/bazel/.bazelrc
+    # covered by patch
+    # echo "common ${builtins.concatStringsSep " " bazelArgs}" >> platform/build-scripts/bazel/.bazelrc
+    # echo "common --registry=file://${bazelRegistry}" >> platform/build-scripts/bazel/.bazelrc
+
+    # remote jdk won't work unpatched for repo fetching phase in nested bazel call
+    echo "run --extra_toolchains=@@rules_java++toolchains+local_jdk//:all --tool_java_runtime_version=${localJdkVersion} --java_runtime_version=${localJdkVersion}" >> platform/build-scripts/bazel/.bazelrc
+
+    # TODO: tricky decision to make, for read flow nested bazel should see it, but for population flow
+    #       there's 2 bazel invocations sharing those dirs - is it safe? Or at least when deps&patches&options are the same?
+    # TODO: repo_cache&vendor_dir location being the same for read&populate flows might change in future?
+    [ -d repo_cache ] && echo "common --repository_cache=../../../repo_cache" >> platform/build-scripts/bazel/.bazelrc
+    [ -d vendor_dir ] && echo "common --vendor_dir=../../../vendor_dir" >> platform/build-scripts/bazel/.bazelrc
+
+    ## INSTALLER PATCHES
+    cp ${restarter}/bin/restarter bin/linux/amd64/restarter
+    cp ${fsnotifier}/bin/fsnotifier bin/linux/amd64/fsnotifier
+    cp ${libdbm}/lib/libdbm.so bin/linux/amd64/libdbm.so
+
+    substituteInPlace \
+      platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt \
+      --replace-fail 'JDK_PATH_HERE' '${jbr}/lib/openjdk'
+    # Regarding brokenPlugins.json:
+    #  We provide an empty brokenPlugins.json because the original file is 2.8 MB in size and can't be reliably
+    #  downloaded without hash changes. The file is not important for the IDEs to function properly.
+    substituteInPlace \
+      platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt \
+      --replace-fail 'BROKEN_PLUGINS_HERE' '${./brokenPlugins.json}'
+    substituteInPlace \
+      platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt \
+      --replace-fail 'XPLAT_LAUNCHER_PREBUILT_PATH_HERE' '${xplat-launcher}'
+
+    substituteInPlace \
+      build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt \
+      --replace-fail 'MAVEN_REPO_HERE' '${mvnRepo}/.m2/repository/' \
+      --replace-fail 'MAVEN_PATH_HERE' '${maven}/maven'
+
+    echo '${buildNumberMinor}.SNAPSHOT' > build.txt
   '';
 
-  bazelRepoCacheFOD = {
-    outputHash = bazelRepoCacheFODHashes.${stdenv.hostPlatform.system};
-    outputHashAlgo = "sha256";
-  };
-
-  #buildPhase = ''
-  #  runHook preBuild
-  #
-  #  java \
-  #    -Djps.kotlin.home=${kotlin'} \
-  #   "@java_argfile"
-  #
-  #  runHook postBuild
-  #'';
   installPhase = ''
     runHook preInstall
+
+    ${bazel}/bin/bazel run \
+      --registry=file://${bazelRegistry} \
+      --repository_cache=repo_cache \
+      --vendor_dir=vendor_dir ${builtins.concatStringsSep " " bazelArgs} \
+      ${bazelTarget} \
+      -- \
+      --jvm_flag=-Dbuild.number=${buildNumberMinor} \
+      --jvm_flag=-Dintellij.build.target.os=current \
+      --jvm_flag=-Dintellij.build.target.arch=current
+      
     mv out/*/artifacts/*-no-jbr.tar.gz $out
+
     runHook postInstall
   '';
 
+  env = {
+    # TODO: remove in newer versions of idea-oss, where nested bazel isn't called or doesn't use java during fetch phase
+    JAVA_HOME = jbr.home;
+  };
+
+  bazelRepoCacheFOD = {
+    outputHash = bazelRepoCacheFODHashes.${stdenv.hostPlatform.system};
+    outputHashAlgo = "sha256";
+  };
+
   passthru = {
     inherit
       version
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index 4c582f6d57d8..e05170b9329f 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -32,6 +32,7 @@
   nativeBuildInputs ? [ ],
   autoPatchelfIgnoreMissingDeps ? null,
   autoPatchelfVendorDirs ? [ ],
+  passthru ? { },
 }:
 let
   # FOD produced by `bazel fetch`
@@ -166,6 +167,10 @@ let
     commandArgs = commandArgs ++ [ "--vendor_dir=vendor_dir" ];
     inherit installPhase;
     command = "build";
+
+    passthru = passthru // {
+      inherit bazelRepoCache;
+    };
   };
 in
-package // { passthru = { inherit bazelRepoCache; }; }
+package
