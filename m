From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomerium: build custom envoy from source
Date: Tue, 01 Dec 2026 12:00:14 +0000
Message-ID: <596076.patch.1e2d0e4778f5@nixpkgs.nixlore.dev>
In-Reply-To: <596076@nixpkgs.nixlore.dev>
References: <596076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596076/commits/1e2d0e4778f5ac221e67dba92507ed91434f0c80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
(cherry picked from commit 20ab333e4baf0d15f31d1fee8a0fba5a2c4276c5)
---
 .../0001-envoy-use-system-toolchains.patch    | 302 +++++++++++++
 .../po/pomerium/envoy-bazel-nix.BUILD.bazel   |  50 +++
 pkgs/by-name/po/pomerium/envoy-deps.json      | 395 ++++++++++++++++++
 .../by-name/po/pomerium/envoy-pgv.BUILD.bazel |   5 +
 pkgs/by-name/po/pomerium/package.nix          | 101 ++---
 pkgs/by-name/po/pomerium/patch-envoy-tree.py  | 220 ++++++++++
 pkgs/by-name/po/pomerium/pomerium-envoy.nix   | 289 +++++++++++++
 pkgs/by-name/po/pomerium/update-envoy.py      | 113 +++++
 pkgs/by-name/po/pomerium/updater.sh           |   1 +
 9 files changed, 1410 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/po/pomerium/0001-envoy-use-system-toolchains.patch
 create mode 100644 pkgs/by-name/po/pomerium/envoy-bazel-nix.BUILD.bazel
 create mode 100644 pkgs/by-name/po/pomerium/envoy-deps.json
 create mode 100644 pkgs/by-name/po/pomerium/envoy-pgv.BUILD.bazel
 create mode 100644 pkgs/by-name/po/pomerium/patch-envoy-tree.py
 create mode 100644 pkgs/by-name/po/pomerium/pomerium-envoy.nix
 create mode 100644 pkgs/by-name/po/pomerium/update-envoy.py

diff --git a/pkgs/by-name/po/pomerium/0001-envoy-use-system-toolchains.patch b/pkgs/by-name/po/pomerium/0001-envoy-use-system-toolchains.patch
new file mode 100644
index 000000000000..3896d8337863
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/0001-envoy-use-system-toolchains.patch
@@ -0,0 +1,302 @@
+diff --git a/BUILD b/BUILD
+index 4c71dda..755d3b1 100644
+--- a/BUILD
++++ b/BUILD
+@@ -2,9 +2,7 @@ load(
+     "@envoy//bazel:envoy_build_system.bzl",
+     "envoy_cc_binary",
+ )
+-load("@hedron_compile_commands//:refresh_compile_commands.bzl", "refresh_compile_commands")
+ load("@rules_foreign_cc//foreign_cc:configure.bzl", "configure_make")
+-load("//bazel/ci/images:oci.bzl", "image")
+ 
+ package(default_visibility = ["//visibility:public"])
+ 
+@@ -59,30 +57,6 @@ envoy_cc_binary(
+     ],
+ )
+ 
+-image(
+-    name = "envoy.image",
+-    srcs = [":envoy"],
+-    repository = "ghcr.io/pomerium/envoy-custom-debug",
+-)
+-
+-image(
+-    name = "envoy.stripped.image",
+-    srcs = [":envoy.stripped"],
+-    repository = "ghcr.io/pomerium/envoy-custom",
+-)
+-
+-image(
+-    name = "envoy.static.image",
+-    srcs = [":envoy.static"],
+-    repository = "ghcr.io/pomerium/envoy-custom-static-debug",
+-)
+-
+-image(
+-    name = "envoy.static.stripped.image",
+-    srcs = [":envoy.static.stripped"],
+-    repository = "ghcr.io/pomerium/envoy-custom-static",
+-)
+-
+ configure_make(
+     name = "openssh_config_h",
+     autoreconf = True,
+@@ -111,12 +85,3 @@ configure_make(
+     ],
+ )
+ 
+-refresh_compile_commands(
+-    name = "refresh_compile_commands",
+-    exclude_headers = "external",
+-    targets = {
+-        "//:envoy": "",
+-        "//test/...": "",
+-        "//tools/...": "",
+-    },
+-)
+diff --git a/WORKSPACE b/WORKSPACE
+index 65931b6..6067474 100644
+--- a/WORKSPACE
++++ b/WORKSPACE
+@@ -2,31 +2,6 @@ workspace(name = "pomerium_envoy")
+ 
+ load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
+ 
+-# Hedron's Compile Commands Extractor for Bazel
+-# https://github.com/hedronvision/bazel-compile-commands-extractor
+-http_archive(
+-    name = "hedron_compile_commands",
+-    sha256 = "e875b18876190b172ab59eaf193c2eec16fff8c46306c5eb0577ef7d1f8a65f7",
+-    strip_prefix = "bazel-compile-commands-extractor-9f69112e3f61b9df76a8275085dabad36ef37c96",
+-    url = "https://github.com/kralicky/bazel-compile-commands-extractor/archive/9f69112e3f61b9df76a8275085dabad36ef37c96.tar.gz",
+-)
+-
+-load("@hedron_compile_commands//:workspace_setup.bzl", "hedron_compile_commands_setup")
+-
+-hedron_compile_commands_setup()
+-
+-load("@hedron_compile_commands//:workspace_setup_transitive.bzl", "hedron_compile_commands_setup_transitive")
+-
+-hedron_compile_commands_setup_transitive()
+-
+-load("@hedron_compile_commands//:workspace_setup_transitive_transitive.bzl", "hedron_compile_commands_setup_transitive_transitive")
+-
+-hedron_compile_commands_setup_transitive_transitive()
+-
+-load("@hedron_compile_commands//:workspace_setup_transitive_transitive_transitive.bzl", "hedron_compile_commands_setup_transitive_transitive_transitive")
+-
+-hedron_compile_commands_setup_transitive_transitive_transitive()
+-
+ envoy_version = "4be7862a2a6d9a7867f576385d545bb0b47b9181"  # v1.38.5
+ 
+ openssh_version = "V_10_3_P1"
+@@ -70,6 +45,7 @@ http_archive(
+     ],
+     sha256 = "1b1c95003a057560451c545de8fb281040fd0b0a38387f0a461f1b018df715d2",
+     strip_prefix = "envoy-" + envoy_version,
++    patch_cmds = ["@patch_envoy_tree@ ."],
+     url = "https://github.com/envoyproxy/envoy/archive/" + envoy_version + ".tar.gz",
+ )
+ 
+@@ -98,17 +74,6 @@ envoy_api_dependencies()
+ 
+ load("@envoy//bazel:repositories.bzl", "envoy_dependencies", "external_http_archive")
+ 
+-external_http_archive(
+-    name = "toolchains_llvm",
+-    patch_args = ["-p1"],
+-    patches = [
+-        "@envoy//bazel:toolchains_llvm.patch",
+-        "@envoy//bazel/foreign_cc:toolchains_llvm_stdc++.patch",
+-        # linux->darwin cross-compile support
+-        "//patches/toolchains_llvm:0002-darwin.patch",
+-    ],
+-)
+-
+ external_http_archive(
+     name = "luajit",
+     build_file = "//bazel/foreign_cc:luajit.BUILD",
+@@ -125,21 +90,6 @@ load("//bazel:repositories.bzl", "patch_antlr4_runtimes")
+ 
+ patch_antlr4_runtimes()
+ 
+-http_archive(
+-    name = "rules_oci",
+-    sha256 = "6d47e0bb9d3c269695cbb35abb603d1db08434376a1210867da8f6f4a9c630ba",
+-    strip_prefix = "rules_oci-" + rules_oci_version,
+-    url = "https://github.com/bazel-contrib/rules_oci/releases/download/v" + rules_oci_version + "/rules_oci-v" + rules_oci_version + ".tar.gz",
+-)
+-
+-load("@rules_oci//oci:dependencies.bzl", "rules_oci_dependencies")
+-
+-rules_oci_dependencies()
+-
+-load("@rules_oci//oci:repositories.bzl", "oci_register_toolchains")
+-
+-oci_register_toolchains(name = "oci")
+-
+ load("@envoy//bazel:bazel_deps.bzl", "envoy_bazel_dependencies")
+ 
+ envoy_bazel_dependencies()
+@@ -160,26 +110,6 @@ load("@envoy//bazel:repo.bzl", "envoy_repo")
+ 
+ envoy_repo()
+ 
+-load("//bazel:toolchains.bzl", "pomerium_envoy_toolchains")
+-
+-pomerium_envoy_toolchains()
+-
+-load("//bazel/sysroots:load_sysroots.bzl", "load_sysroots")
+-
+-load_sysroots()
+-
+-load("//bazel/cxx_libs:load_cxx_cross_libs.bzl", "load_cxx_cross_libs")
+-
+-load_cxx_cross_libs()
+-
+-load("//bazel/llvm_extras:load_llvm_extras.bzl", "load_llvm_extras")
+-
+-load_llvm_extras()
+-
+-load("@llvm_toolchain//:toolchains.bzl", "llvm_register_toolchains")
+-
+-llvm_register_toolchains()
+-
+ envoy_http_archive(
+     name = "openssh_portable",
+     build_file = "//bazel/foreign_cc:openssh.BUILD",
+diff --git a/bazel/foreign_cc/openssh/include/config_linux/config.h b/bazel/foreign_cc/openssh/include/config_linux/config.h
+index a9c6142..0209f12 100644
+--- a/bazel/foreign_cc/openssh/include/config_linux/config.h
++++ b/bazel/foreign_cc/openssh/include/config_linux/config.h
+@@ -1157,7 +1157,6 @@
+ #define HAVE_RLIMIT_NPROC /**/
+ 
+ /* Define to 1 if you have the <rpc/types.h> header file. */
+-#define HAVE_RPC_TYPES_H 1
+ 
+ /* Define to 1 if you have the `rresvport_af' function. */
+ #define HAVE_RRESVPORT_AF 1
+diff --git a/envoy.bazelrc b/envoy.bazelrc
+index e87a20e..45d53cb 100644
+--- a/envoy.bazelrc
++++ b/envoy.bazelrc
+@@ -98,8 +98,6 @@ build:macos --action_env=PATH=/opt/homebrew/bin:/opt/local/bin:/usr/local/bin:/u
+ build:macos --host_action_env=PATH=/opt/homebrew/bin:/opt/local/bin:/usr/local/bin:/usr/bin:/bin
+ build:macos --define tcmalloc=disabled
+ build:macos --cxxopt=-Wno-nullability-completeness
+-build:macos --@toolchains_llvm//toolchain/config:compiler-rt=false
+-build:macos --@toolchains_llvm//toolchain/config:libunwind=false
+ 
+ 
+ #############################################################################
+@@ -108,16 +106,12 @@ build:macos --@toolchains_llvm//toolchain/config:libunwind=false
+ 
+ # Common flags for Clang (shared between all clang variants)
+ common:clang-common --linkopt=-fuse-ld=lld
+-common:clang-common --@toolchains_llvm//toolchain/config:compiler-rt=false
+-common:clang-common --@toolchains_llvm//toolchain/config:libunwind=false
+ 
+ # Clang with libc++ (default)
+-common:clang --config=clang-common
+ common:clang --config=libc++
+ common:clang --repo_env=BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN=1
+ 
+ # Clang installed to non-standard location (ie not /opt/llvm/)
+-common:clang-local --config=clang-common
+ common:clang-local --config=libc++
+ 
+ # Use gold linker for gcc compiler.
+@@ -144,7 +138,6 @@ build:gcc --action_env=BAZEL_LINKOPTS=-lm:-fuse-ld=gold
+ 
+ # libc++ - default for clang
+ common:libc++ --action_env=CXXFLAGS=-stdlib=libc++
+-common:libc++ --action_env=LDFLAGS="-stdlib=libc++ -fuse-ld=lld"
+ common:libc++ --action_env=BAZEL_CXXOPTS=-stdlib=libc++
+ common:libc++ --action_env=BAZEL_LINKLIBS=-l%:libc++.a:-l%:libc++abi.a
+ common:libc++ --action_env=BAZEL_LINKOPTS=-lm:-pthread
+@@ -270,7 +263,6 @@ build:asan-common --build_tag_filters=-no_san
+ build:asan-common --test_tag_filters=-no_san
+ build:asan-common --copt -fsanitize=address,undefined
+ build:asan-common --linkopt -fsanitize=address,undefined
+-# vptr and function sanitizer are enabled in asan when using --config=clang.
+ build:asan-common --copt -fno-sanitize=vptr,function
+ build:asan-common --linkopt -fno-sanitize=vptr,function
+ build:asan-common --copt -DADDRESS_SANITIZER=1
+@@ -463,21 +455,17 @@ build:docker-sandbox --experimental_docker_verbose
+ build:docker-sandbox --experimental_enable_docker_sandbox
+ 
+ build:docker-clang --config=docker-sandbox
+-build:docker-clang --config=clang
+ 
+ build:docker-gcc --config=docker-sandbox
+ build:docker-gcc --config=gcc
+ 
+ build:docker-asan --config=docker-sandbox
+-build:docker-asan --config=clang
+ build:docker-asan --config=asan
+ 
+ build:docker-msan --config=docker-sandbox
+-build:docker-msan --config=clang
+ build:docker-msan --config=msan
+ 
+ build:docker-tsan --config=docker-sandbox
+-build:docker-tsan --config=clang
+ build:docker-tsan --config=tsan
+ 
+ 
+diff --git a/pomerium.bazelrc b/pomerium.bazelrc
+index 1392bb8..66558e0 100644
+--- a/pomerium.bazelrc
++++ b/pomerium.bazelrc
+@@ -3,7 +3,6 @@ build:linux --copt="-Wno-error=unused-command-line-argument"
+ # The quiche library is partially annotated for nullability.
+ build --copt="-Wno-nullability-completeness"
+ build --cxxopt=-std=c++23 --host_cxxopt=-std=c++23
+-build --config=clang
+ 
+ build:asan-common --test_env=UBSAN_SYMBOLIZER_PATH
+ build:tsan --test_env=TSAN_SYMBOLIZER_PATH
+@@ -12,16 +11,11 @@ build:tsan --test_env=TSAN_SYMBOLIZER_PATH
+ 
+ # Force all cc targets built with the llvm toolchain to use compiler-rt and libunwind. This removes
+ # the dependency on libgcc.
+-common:clang-common --@toolchains_llvm//toolchain/config:compiler-rt=true
+-common:clang-common --@toolchains_llvm//toolchain/config:libunwind=true
+ # Same as above, but applies to foreign_cc targets using autotools/cmake, which may not inherit the
+ # link flags applied by the toolchain.
+ # FIXME: this should not be necessary, but not having it breaks c-only foreign_cc dependencies
+ # that use cmake. The c-only targets DO inherit flags from the toolchain's conly_flags option, but
+ # that also breaks other C targets when set due to unused compiler flag errors.
+-common:libc++ --action_env=LDFLAGS="-stdlib=libc++ -fuse-ld=lld -rtlib=compiler-rt"
+-common:sanitizer --action_env=LDFLAGS="-stdlib=libc++ -fuse-ld=lld -rtlib=compiler-rt -l:libunwind.a"
+-common:coverage --action_env=LDFLAGS="-stdlib=libc++ -fuse-ld=lld -rtlib=compiler-rt -l:libunwind.a"
+ 
+ # Disable cgo. If cgo is enabled, some of the cc toolchain flags will propagate to the go toolchain,
+ # which causes fPIC mismatch errors.
+diff --git a/bazel/foreign_cc/luajit.bzl b/bazel/foreign_cc/luajit.bzl
+--- a/bazel/foreign_cc/luajit.bzl
++++ b/bazel/foreign_cc/luajit.bzl
+@@ -73,7 +73,7 @@ def _get_host_platform():
+ 
+     if "@platforms//cpu:x86_64" in HOST_CONSTRAINTS:
+         host_arch = "x64"
+-    elif "@platforms//cpu:arm64" in HOST_CONSTRAINTS:
++    elif "@platforms//cpu:arm64" in HOST_CONSTRAINTS or "@platforms//cpu:aarch64" in HOST_CONSTRAINTS:
+         host_arch = "arm64"
+     else:
+         fail("unknown host platform: %s" % HOST_CONSTRAINTS)
+diff --git a/source/common/apple.h b/source/common/apple.h
+--- a/source/common/apple.h
++++ b/source/common/apple.h
+@@ -1,7 +1,2 @@
++// Nix links against its own libcxx rather than Apple's system libc++.1.dylib.
+ #include <version>
+-
+-#if defined(__APPLE__)
+-#if !_LIBCPP_HAS_VENDOR_AVAILABILITY_ANNOTATIONS
+-#error "vendor availability annotations are not enabled"
+-#endif
+-#endif
diff --git a/pkgs/by-name/po/pomerium/envoy-bazel-nix.BUILD.bazel b/pkgs/by-name/po/pomerium/envoy-bazel-nix.BUILD.bazel
new file mode 100644
index 000000000000..c7a97bb02990
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/envoy-bazel-nix.BUILD.bazel
@@ -0,0 +1,50 @@
+load("@aspect_bazel_lib//lib/private:jq_toolchain.bzl", "jq_toolchain")
+load("@bazel_tools//tools/sh:sh_toolchain.bzl", "sh_toolchain")
+
+exports_files([
+    "protoc-gen-validate",
+    "yq",
+    "jq",
+])
+
+sh_toolchain(
+    name = "local_sh_impl",
+    path = "@bash@",
+)
+
+toolchain(
+    name = "local_sh",
+    toolchain = ":local_sh_impl",
+    toolchain_type = "@bazel_tools//tools/sh:toolchain_type",
+)
+
+jq_toolchain(
+    name = "jq_nix_impl",
+    bin = ":jq",
+)
+
+toolchain(
+    name = "jq_nix",
+    toolchain = ":jq_nix_impl",
+    toolchain_type = "@aspect_bazel_lib//lib:jq_toolchain_type",
+)
+
+platform(
+    name = "darwin_arm64",
+    constraint_values = [
+        "@platforms//cpu:aarch64",
+        "@platforms//os:macos",
+    ],
+)
+
+# Synthetic C++ toolchain alias for cross-platform `--nobuild` dependency
+# discovery from Linux hosts; not registered during normal builds.
+toolchain(
+    name = "darwin_arm64_cc_toolchain",
+    target_compatible_with = [
+        "@platforms//cpu:aarch64",
+        "@platforms//os:macos",
+    ],
+    toolchain = "@local_config_cc//:@cc_compiler@",
+    toolchain_type = "@bazel_tools//tools/cpp:toolchain_type",
+)
diff --git a/pkgs/by-name/po/pomerium/envoy-deps.json b/pkgs/by-name/po/pomerium/envoy-deps.json
new file mode 100644
index 000000000000..d0ec7be2ae5a
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/envoy-deps.json
@@ -0,0 +1,395 @@
+{
+  "hash": "sha256-xUFjxH7Gx8odF6uKLzT8kEVDrUeAiPLwuR1R79BZbV4=",
+  "entries": [
+    {
+      "sha256": "0485886f4d2aa3b666540e752d7a2e8eed9b79f6840f8f1cfad3b41f135cdb76",
+      "urls": [
+        "https://github.com/envoyproxy/toolshed/releases/download/bazel-v0.4.13.post0/toolshed-bazel-v0.4.13.post0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "08033a0886b470d4ea836a6b785ef6ef7d638265e5523a37718cdd6d1ef6a409",
+      "urls": [
+        "https://github.com/google/quiche/archive/e68fe05e70da74a3ea282d927c76f76b4bc4e710.tar.gz"
+      ]
+    },
+    {
+      "sha256": "098ba13578e796c00c853a2161f382647f32eb9a77099e1c88bc5299333d0d6e",
+      "urls": [
+        "https://github.com/bazelbuild/rules_python/archive/1.9.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "0a4f9a1c0bcc83629eb30d1c278883d32dec0f701efcdabd7bebf33fef8dab71",
+      "urls": [
+        "https://github.com/google/cel-cpp/archive/v0.14.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "0af37b800953130b47c075b56683ee60bdc3eda3c37fc6004193f5b569758204",
+      "urls": [
+        "https://github.com/grpc/grpc/archive/v1.76.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "13583c5a312861648449845b709722676a3c9b43396b6b8e9cbe4538feb74ad2",
+      "urls": [
+        "https://github.com/google/cel-spec/archive/v0.25.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "14a225870ab4e91869652cfd69ef2028277fc1dc4910d65d353b62d6e0ae21f4",
+      "urls": [
+        "https://github.com/bazelbuild/rules_proto/archive/refs/tags/7.1.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "17b18cb4f92ab7b94aa343ce78531b73960b1bed2ba166e5b02c9fdf0b0ac270",
+      "urls": [
+        "https://github.com/bazelbuild/rules_java/releases/download/7.12.5/rules_java-7.12.5.tar.gz"
+      ]
+    },
+    {
+      "sha256": "1b1c95003a057560451c545de8fb281040fd0b0a38387f0a461f1b018df715d2",
+      "urls": [
+        "https://github.com/envoyproxy/envoy/archive/4be7862a2a6d9a7867f576385d545bb0b47b9181.tar.gz"
+      ]
+    },
+    {
+      "sha256": "1e54959a3f3cb675938d858603ad69d0f3f7c82439fc2bf86d7232daec2bd10e",
+      "urls": [
+        "https://github.com/Neargye/magic_enum/archive/v0.9.8.tar.gz"
+      ]
+    },
+    {
+      "sha256": "20da84f8efe8f53c10cbde79d2cdd1e63365b0ae1ad9de22af56aa1a49d59330",
+      "urls": [
+        "https://github.com/bufbuild/protoc-gen-validate/archive/refs/tags/v1.3.3.zip"
+      ]
+    },
+    {
+      "sha256": "25cb043240f828a8c51beb830569634bc7ac603978e0f69d6b63558dadefd49a",
+      "urls": [
+        "https://github.com/jbeder/yaml-cpp/archive/refs/tags/yaml-cpp-0.9.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "26d4021f6898e23b82ef953078389dd49ac2b5618ac564ade4ef87cced147b38",
+      "urls": [
+        "https://github.com/bazelbuild/rules_license/releases/download/1.0.0/rules_license-1.0.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "283fa1cdaaf172337898749cf4b9b1ef5ea269da59540954e51fba0e7b8f277a",
+      "urls": [
+        "https://github.com/bazelbuild/rules_cc/releases/download/0.2.17/rules_cc-0.2.17.tar.gz"
+      ]
+    },
+    {
+      "sha256": "28db894977ac51c8f3ab7c6dc9d655a85510366734e900b3c5302ce1ed91256c",
+      "urls": [
+        "https://github.com/bazelbuild/rules_swift/releases/download/2.4.0/rules_swift.2.4.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "2a0860a336ae836b54671cbbe0710eec17c64ef70c4c5a88ccfd47ea6e3739bd",
+      "urls": [
+        "https://github.com/rules-proto-grpc/rules_proto_grpc/releases/download/4.6.0/rules_proto_grpc-4.6.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "2a6bef88f8cccda4a63a2f4bb09e655b3ee5ea0a2ce68d16e6ea2d5f5c4be9c1",
+      "urls": [
+        "https://github.com/google/tcmalloc/archive/12f255231938d30493186b0a037feedd70f5a1c1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "32759728913c376ba45b0116869b71b68b1c2ebf8f2bcf7b41222bc07b773d73",
+      "urls": [
+        "https://github.com/bazelbuild/rules_foreign_cc/archive/0.15.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "3560f7dd3f08e16b9f84d877a5be21ec62071564783009571af5fcc6fad734d2",
+      "urls": [
+        "https://github.com/google/boringssl/archive/0.20260413.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "365ff6aec0b1612fb964a763ca73748d80e0b3379cbdd9f82d86333eb8ae4638",
+      "urls": [
+        "https://github.com/antlr/antlr4/archive/refs/tags/4.13.1.zip"
+      ]
+    },
+    {
+      "sha256": "3709d1745ba4be4ef054449647b62e424267066eca887bb00dd29242cb8463a0",
+      "urls": [
+        "https://github.com/bazelbuild/rules_shell/releases/download/v0.7.1/rules_shell-v0.7.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "37d7284556b20954e56e1ca85b80226768902e2edabd3b649e9e72c0c9012ee3",
+      "urls": [
+        "https://github.com/facebook/zstd/archive/v1.5.7.tar.gz"
+      ]
+    },
+    {
+      "sha256": "3b5b49006181f5f8ff626ef8ddceaa95e9bb8ad294f7b5d7b11ea9f7ddaf8c59",
+      "urls": [
+        "https://github.com/bazelbuild/bazel-skylib/releases/download/1.9.0/bazel-skylib-1.9.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "4314e2a7cbac89cac25a2f2322870f343d81579756ceff7f431803c2c9090195",
+      "urls": [
+        "https://github.com/abseil/abseil-cpp/archive/20260107.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "47c5ea7949f68e7f7b344350c59b6bd31eeb921f0eec6c3a566e27cf1951470c",
+      "urls": [
+        "https://github.com/prometheus/client_model/archive/v0.6.2.tar.gz"
+      ]
+    },
+    {
+      "sha256": "4b92eb0c06d10683f7447ce9406cb97cd4b453be18d7279320f7b2f025c10187",
+      "urls": [
+        "https://github.com/nlohmann/json/archive/v3.12.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "4c80e5fe044ce5f8055b20a2f141ee32ec2614000f3e95d2aa81611a4c8f5213",
+      "urls": [
+        "https://github.com/libevent/libevent/archive/62c152d9a7cd264b993dad730c4163c6ede2e0a3.tar.gz"
+      ]
+    },
+    {
+      "sha256": "4ffa45a827646692e7b26e2a8c0dcbc1b1763a26def2fbbd82362970962a2fcf",
+      "urls": [
+        "https://github.com/google/gurl/archive/dd4080fec0b443296c0ed0036e1e776df8813aa7.tar.gz"
+      ]
+    },
+    {
+      "sha256": "52c85df79badc45da7e6a8735e8090b05a961b0208756187e1492a40db2d1f5f",
+      "urls": [
+        "https://github.com/open-telemetry/opentelemetry-proto/archive/v1.10.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "532224ed052bcd5f4c6be0ed9bb2b8c88dfe7e26e3eb4dd9335303b059df6691",
+      "urls": [
+        "https://github.com/cameron314/readerwriterqueue/archive/v1.0.7.tar.gz"
+      ]
+    },
+    {
+      "sha256": "53cadea9109e646a93ed4dc90c9bbcaa8073c7c3df745b92f6a5000daf7aa3da",
+      "urls": [
+        "https://github.com/aspect-build/bazel-lib/releases/download/v2.21.2/bazel-lib-v2.21.2.tar.gz"
+      ]
+    },
+    {
+      "sha256": "5f80964108981c6ad979c735f0b4877d5f49914c2a062f8e88282f26bf61de0c",
+      "urls": [
+        "https://github.com/axboe/liburing/archive/liburing-2.14.tar.gz"
+      ]
+    },
+    {
+      "sha256": "695fd197fa5aff8fc67b5f2bbc110490a875cdf7a41686ac8512fb480fa8ada7",
+      "urls": [
+        "https://github.com/fmtlib/fmt/releases/download/12.1.0/fmt-12.1.0.zip"
+      ]
+    },
+    {
+      "sha256": "6a0561b50b8f5f6434a6a9e667a67026f2b2064a1ffa959c6b2dae320161c2a8",
+      "urls": [
+        "https://github.com/zlib-ng/zlib-ng/archive/2.3.2.tar.gz"
+      ]
+    },
+    {
+      "sha256": "6b6599b54c88d75904b7471f5ca34a725fa0af92e134dd1a32d5b395aa4b4ca8",
+      "urls": [
+        "https://github.com/protocolbuffers/protobuf/releases/download/v33.2/protobuf-33.2.tar.gz"
+      ]
+    },
+    {
+      "sha256": "6dfbd649fde380f7a2256def43b9c6374c6d6fe768178b09e39eedf874b139f4",
+      "urls": [
+        "https://github.com/openhistogram/libcircllhist/archive/refs/tags/py-0.3.2.tar.gz"
+      ]
+    },
+    {
+      "sha256": "73ad768dfe824c736d0a8a81521867b1fb7a822acda2ed265897c03de6ae6767",
+      "urls": [
+        "https://github.com/bazelbuild/rules_apple/releases/download/3.20.1/rules_apple.3.20.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "74c978eab040ad4ec38ce0d0970ac813cc2c6f4f6f4f121c0414719487edc991",
+      "urls": [
+        "https://mirror.bazel.build/bazel_java_tools/releases/java/v13.6.1/java_tools-v13.6.1.zip"
+      ]
+    },
+    {
+      "sha256": "7b63435aa19cc6a0cfd1a82fbdf2c7a2f0a94db1a79ff7a4469ffa94286261ab",
+      "urls": [
+        "https://github.com/bazel-contrib/jq.bzl/releases/download/v0.1.0/jq.bzl-v0.1.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "7e87d13734076fa4f626f6144ce9a02717198b3f054341a6886e2107b048b235",
+      "urls": [
+        "https://github.com/mirror/tclap/archive/v1.2.5.tar.gz"
+      ]
+    },
+    {
+      "sha256": "816c96e8e8f193b40151dad7e8ff37b1221d019dbcb9c35cd3fadbfe6477dfec",
+      "urls": [
+        "https://github.com/google/brotli/archive/v1.2.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "82363065ca2c978398d2307fe960c301a0b6655d55981fac017783bba22771d9",
+      "urls": [
+        "https://github.com/cncf/xds/archive/8bfbf64dc13ee1a570be4fbdcfccbdd8532463f0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "852b71bfa15712cec124e4a57179b6bc95d59fdf5052945f5d550e072501a769",
+      "urls": [
+        "https://github.com/bazelbuild/platforms/archive/1.0.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "85c341e957ba58482892a8088e4a34391d15bd98917f0993ecb62f008d6986d6",
+      "urls": [
+        "https://github.com/bazel-contrib/toolchains_llvm/releases/download/v1.7.0/toolchains_llvm-v1.7.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "86d3dc8f59d253524f933aaf2f3c05896cb0b605fc35b460c0b4b039996124c6",
+      "urls": [
+        "https://github.com/bazelbuild/rules_go/releases/download/v0.60.0/rules_go-v0.60.0.zip"
+      ]
+    },
+    {
+      "sha256": "87adb1357bb5a932fa0de6fed0fc37412490a0c96f5259855008f208cf53a74f",
+      "urls": [
+        "https://github.com/bazelbuild/rules_fuzzing/archive/v0.7.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "8a878777a18a013e0ee6604629d1b5f29b162354c14489ad1dccd370f14ac372",
+      "urls": [
+        "https://github.com/open-telemetry/opentelemetry-cpp/archive/refs/tags/v1.26.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "912dd7cc3b3e8a79c52fd7fb9c0f4ecf0aaa73e45efda880266a2d6e26b84ef5",
+      "urls": [
+        "https://github.com/c-ares/c-ares/releases/download/v1.34.6/c-ares-1.34.6.tar.gz"
+      ]
+    },
+    {
+      "sha256": "9555d9cf7bd541ea5fdb67d7d6b72ea44da77df3e27b960b4155dc0c6b81d476",
+      "urls": [
+        "https://github.com/grpc-ecosystem/proto-converter/archive/1db76535b86b80aa97489a1edcc7009e18b67ab7.zip"
+      ]
+    },
+    {
+      "sha256": "97fc354dddfd3ea03e7bf2ad74129291ed6fad7ff39d3bd8daec738a3672eb8a",
+      "urls": [
+        "https://github.com/googleapis/googleapis/archive/fd52b5754b2b268bc3a22a10f29844f206abb327.tar.gz"
+      ]
+    },
+    {
+      "sha256": "a835fe55fbdcd8e80f38584ab22d0840662c67f2feb36bd679402da9641dc71e",
+      "urls": [
+        "https://github.com/google/re2/releases/download/2024-07-02/re2-2024-07-02.zip"
+      ]
+    },
+    {
+      "sha256": "aae608dfe8213dfd05d909a57718ef82f30722c392344583d3f39050c7f29a80",
+      "urls": [
+        "https://github.com/Cyan4973/xxHash/archive/v0.8.3.tar.gz"
+      ]
+    },
+    {
+      "sha256": "ab3f16d82df6946543565cfb0d2810d387d79a3a43e0431695b03466188e2680",
+      "urls": [
+        "https://github.com/LuaJIT/LuaJIT/archive/871db2c84ecefd70a850e03a6c340214a81739f0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "adfdb3cffab3a99a63363d844d559a81965d2b61a6062dd51a3d2478d416768f",
+      "urls": [
+        "https://github.com/bazel-contrib/bazel_features/releases/download/v1.45.0/bazel_features-v1.45.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "b51d82b561a78ab21d265107b0edbf98d68a390b4103992d0b03258bb3819601",
+      "urls": [
+        "https://github.com/bazel-contrib/yq.bzl/releases/download/v0.1.1/yq.bzl-v0.1.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "b53f6491e742549f13866628ddffcc75d1f3b2d6987dc4f14a16b242113c890b",
+      "urls": [
+        "https://github.com/bazelbuild/apple_support/releases/download/1.17.1/apple_support.1.17.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "bbc764c252d061281b2359277a4d46480e2dcfaf72afc1ce6e00ada58ccbfd4c",
+      "urls": [
+        "https://github.com/bazelbuild/rules_rust/releases/download/0.69.0/rules_rust-0.69.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "bc13a9c57a8dd7d5196888211e5ede657cb64a3ce968608697e4f668251a8487",
+      "urls": [
+        "https://www.antlr.org/download/antlr-4.13.1-complete.jar"
+      ]
+    },
+    {
+      "sha256": "c1a4420b1a25ba7336f62afd42ed5974d93455a2ab8c769b5e8e0c8ff8eedadc",
+      "urls": [
+        "https://github.com/openssh/openssh-portable/archive/V_10_3_P1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "d18d919175f9e4d740ace6b52f0f4f91284160c454e91b36ffd6456282a02206",
+      "urls": [
+        "https://github.com/gperftools/gperftools/releases/download/gperftools-2.18.1/gperftools-2.18.1.tar.gz"
+      ]
+    },
+    {
+      "sha256": "d8862955c6d74e5846b3f580b1605d2428b11d97a410d86e2fb13e857cd3a744",
+      "urls": [
+        "https://github.com/gabime/spdlog/archive/v1.17.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "dbd2d449fca10c1cd655efe21eee34fe880f4ff5fe7f01562f7829ca8dd4b2bf",
+      "urls": [
+        "https://github.com/proxy-wasm/proxy-wasm-cpp-host/archive/beb8a4ece9eede4ab21d89d723359607600296d4.tar.gz"
+      ]
+    },
+    {
+      "sha256": "de9c6411e8f1b45dd67ce2b93e9243731aec37df6d65cc20dcd574d2d0b65d0f",
+      "urls": [
+        "https://github.com/bazelbuild/rules_pkg/archive/1.2.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "e178687730c207f3a659730096df192b52d3752786c068b8e5ee7aeb8edae05a",
+      "urls": [
+        "https://github.com/nghttp2/nghttp2/releases/download/v1.66.0/nghttp2-1.66.0.tar.gz"
+      ]
+    },
+    {
+      "sha256": "f81c3162b1046fe8b84b9a0dbdd383e24fdbcf88583b9cb6028f90d04d90696a",
+      "urls": [
+        "https://github.com/google/flatbuffers/archive/v25.12.19.tar.gz"
+      ]
+    }
+  ]
+}
diff --git a/pkgs/by-name/po/pomerium/envoy-pgv.BUILD.bazel b/pkgs/by-name/po/pomerium/envoy-pgv.BUILD.bazel
new file mode 100644
index 000000000000..899d7051aa71
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/envoy-pgv.BUILD.bazel
@@ -0,0 +1,5 @@
+alias(
+    name = "protoc-gen-validate",
+    actual = "@//bazel/nix:protoc-gen-validate",
+    visibility = ["//visibility:public"],
+)
diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 0a0a63263ad2..7acd742ca047 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -1,15 +1,13 @@
 {
-  buildGoModule,
+  buildGo126Module,
   buildNpmPackage,
-  runCommand,
-  runCommandCC,
+  callPackage,
   fetchFromGitHub,
+  jq,
   lib,
   nixosTests,
   pomerium-cli,
-  patchelf,
-  moreutils,
-  jq,
+  stdenv,
 }:
 
 let
@@ -20,6 +18,8 @@ let
     mapAttrsToList
     ;
 
+  pomerium-envoy = callPackage ./pomerium-envoy.nix { };
+
   version = "0.33.4";
   src = fetchFromGitHub {
     owner = "pomerium";
@@ -40,26 +40,8 @@ let
       runHook postBuild
     '';
   };
-
-  getEnvoy = buildGoModule {
-    pname = "pomerium-get-envoy";
-    inherit
-      src
-      version
-      vendorHash
-      overrideModAttrs
-      ;
-
-    subPackages = [
-      "pkg/envoy/get-envoy"
-    ];
-
-    # get-envoy's envoy version is pinned via pkg/envoy/envoyversion, which
-    # relies on a specific version of github.com/pomerium/envoy-custom as a Go module,
-    # and then fetches that version's release binaries from GHCR.
-  };
 in
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "pomerium";
   inherit
     src
@@ -68,45 +50,7 @@ buildGoModule (finalAttrs: {
     overrideModAttrs
     ;
 
-  envoyBinariesRaw =
-    runCommand "pomerium-envoy-binaries-raw"
-      {
-        nativeBuildInputs = [ getEnvoy ];
-
-        outputHashAlgo = "sha256";
-        outputHashMode = "recursive";
-        outputHash = "sha256-SX+LpYGwMb33eVRo6TO7rPUfSlMMfD0N4zvZZRnkG2w=";
-
-        meta = {
-          homepage = "https://github.com/pomerium/envoy-custom";
-          sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-        };
-      }
-      ''
-        mkdir $out
-        cd $out
-        get-envoy
-        chmod +x envoy-darwin-arm64 envoy-linux-amd64 envoy-linux-arm64
-      '';
-  envoyBinaries =
-    runCommandCC "pomerium-envoy-binaries"
-      {
-        nativeBuildInputs = [
-          patchelf
-          moreutils
-          jq
-        ];
-      }
-      ''
-        mkdir $out
-        cp ${finalAttrs.envoyBinariesRaw}/* $out
-        chmod -R +w $out
-
-        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/envoy-linux-amd64
-        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/envoy-linux-arm64
-        jq ".digest = \"sha256:$(sha256sum $out/envoy-linux-amd64 | cut -f1 -d' ')\"" $out/envoy-linux-amd64.lock | sponge $out/envoy-linux-amd64.lock
-        jq ".digest = \"sha256:$(sha256sum $out/envoy-linux-arm64 | cut -f1 -d' ')\"" $out/envoy-linux-arm64.lock | sponge $out/envoy-linux-arm64.lock
-      '';
+  nativeBuildInputs = [ jq ];
 
   ui = buildNpmPackage {
     pname = "pomerium-ui";
@@ -151,8 +95,32 @@ buildGoModule (finalAttrs: {
     ];
 
   preBuild = ''
-    # Insert embedded envoy.
-    cp -r ${finalAttrs.envoyBinaries}/* pkg/envoy/files
+    # Verify pomerium-envoy.nix matches the envoy-custom revision pinned in go.mod.
+    goModEnvoyRev=$(sed -n 's|.*github.com/pomerium/envoy-custom .*-\([0-9a-f]\{12\}\)$|\1|p' go.mod)
+    if [[ -z "$goModEnvoyRev" || "${pomerium-envoy.src.rev}" != "$goModEnvoyRev"* ]]; then
+      echo "ERROR: go.mod references pomerium/envoy-custom rev '$goModEnvoyRev', but pomerium-envoy.nix is at '${pomerium-envoy.src.rev}'; run pomerium/updater.sh" >&2
+      exit 1
+    fi
+
+    # Insert embedded envoy built from source.
+    envoyFile="envoy-${stdenv.hostPlatform.go.GOOS}-${stdenv.hostPlatform.go.GOARCH}"
+    cp "${lib.getExe pomerium-envoy}" "pkg/envoy/files/$envoyFile"
+    jq -n \
+      --arg filename "$envoyFile" \
+      --argjson size "$(stat -c %s "pkg/envoy/files/$envoyFile")" \
+      --arg digest "sha256:$(sha256sum "pkg/envoy/files/$envoyFile" | cut -f1 -d' ')" \
+      --arg version "${pomerium-envoy.version}" \
+      --arg rev "${pomerium-envoy.src.rev}" \
+      '{
+        filename: $filename,
+        size: $size,
+        digest: $digest,
+        version: $version,
+        labels: {
+          BUILD_SCM_REMOTE: "https://github.com/pomerium/envoy-custom.git",
+          BUILD_SCM_REVISION: $rev
+        }
+      }' > "pkg/envoy/files/$envoyFile.lock"
 
     # put the built UI files where they will be picked up as part of binary build
     cp -r ${finalAttrs.ui}/* ui/dist
@@ -163,6 +131,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru = {
+    envoy = pomerium-envoy;
     tests = {
       inherit (nixosTests) pomerium;
       inherit pomerium-cli;
diff --git a/pkgs/by-name/po/pomerium/patch-envoy-tree.py b/pkgs/by-name/po/pomerium/patch-envoy-tree.py
new file mode 100644
index 000000000000..f6c7572b862a
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/patch-envoy-tree.py
@@ -0,0 +1,220 @@
+#!/usr/bin/env python3
+"""Patch an Envoy source tree for offline Bazel builds inside the Nix sandbox.
+
+Works for both standalone Envoy workspaces (run in postPatch on `.`) and
+external consumer workspaces such as pomerium/envoy-custom (run via Bazel
+`patch_cmds` on the `@envoy` http_archive).
+"""
+
+import argparse
+import os
+import sys
+
+
+def replace_if_present(root: str, rel: str, old: str, new: str) -> None:
+    path = os.path.join(root, rel)
+    if not os.path.exists(path):
+        return
+    with open(path, "r") as f:
+        txt = f.read()
+    if old in txt:
+        with open(path, "w") as f:
+            f.write(txt.replace(old, new))
+
+
+def main() -> int:
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("root", nargs="?", default=".", help="Envoy source root")
+    parser.add_argument("--python", help="Path to Nix python3 interpreter")
+    parser.add_argument("--bash", help="Path to Nix bash interpreter")
+    parser.add_argument("--pgv-build", required=True, help="Path to replacement BUILD.bazel for protoc-gen-validate")
+    parser.add_argument("--use-rust", action="store_true", help="Register Rust toolchains in dependency_imports.bzl")
+    args = parser.parse_args()
+
+    root = args.root
+
+    # Drop -Werror and pinned javabase flags.
+    replace_if_present(root, "bazel/envoy_internal.bzl", '"-Werror",', "")
+    bazelrc = os.path.join(root, ".bazelrc")
+    if os.path.exists(bazelrc):
+        with open(bazelrc, "r") as f:
+            lines = [l for l in f if "javabase=" not in l]
+        with open(bazelrc, "w") as f:
+            f.writelines(lines)
+
+    # Fix python shebang in luajit.patch if present.
+    if args.python:
+        replace_if_present(
+            root,
+            "bazel/foreign_cc/luajit.patch",
+            "#!/usr/bin/env python3",
+            f"#!{args.python}",
+        )
+
+    # Build protoc from the vendored protobuf source instead of downloading
+    # dynamically-linked per-arch prebuilt binaries.
+    replace_if_present(
+        root,
+        "bazel/protobuf.patch",
+        '":linux-aarch_64": "@com_google_protobuf_protoc_linux_aarch_64//:protoc",',
+        '":linux-aarch_64": ":compiled_protoc",',
+    )
+    replace_if_present(
+        root,
+        "bazel/protobuf.patch",
+        '":linux-x86_64": "@com_google_protobuf_protoc_linux_x86_64//:protoc",',
+        '":linux-x86_64": ":compiled_protoc",',
+    )
+    replace_if_present(
+        root,
+        "bazel/protobuf.patch",
+        '":osx-aarch_64": "@com_google_protobuf_protoc_osx_aarch_64//:protoc",',
+        '":osx-aarch_64": ":compiled_protoc",',
+    )
+    replace_if_present(
+        root,
+        "bazel/protobuf.patch",
+        '":osx-x86_64": "@com_google_protobuf_protoc_osx_x86_64//:protoc",',
+        '":osx-x86_64": ":compiled_protoc",',
+    )
+
+    # Alias com_envoyproxy_protoc_gen_validate//:protoc-gen-validate to nixpkgs.
+    api_repos = os.path.join(root, "api/bazel/repositories.bzl")
+    if os.path.exists(api_repos):
+        with open(api_repos, "r") as f:
+            txt = f.read()
+        marker = 'name = "com_envoyproxy_protoc_gen_validate",'
+        if marker in txt and "patch_cmds" not in txt[txt.index(marker) : txt.index(marker) + 350]:
+            txt = txt.replace(
+                marker,
+                marker + f'\n        patch_cmds = ["cp {args.pgv_build} BUILD.bazel"],',
+                1,
+            )
+            with open(api_repos, "w") as f:
+                f.write(txt)
+
+    # Fix bash shebang in rules_foreign_cc.
+    if args.bash:
+        repos_bzl = os.path.join(root, "bazel/repositories.bzl")
+        if os.path.exists(repos_bzl):
+            with open(repos_bzl, "r") as f:
+                txt = f.read()
+            marker = 'patches = ["@envoy//bazel:rules_foreign_cc.patch"],'
+            if marker in txt and "linux_commands.bzl" not in txt:
+                txt = txt.replace(
+                    marker,
+                    marker
+                    + f' patch_cmds = ["sed -i.bak \'s,#!/usr/bin/env bash,#!{args.bash},\' foreign_cc/private/framework/toolchains/linux_commands.bzl foreign_cc/private/framework/toolchains/macos_commands.bzl && rm -f foreign_cc/private/framework/toolchains/*.bak"],',
+                    1,
+                )
+                with open(repos_bzl, "w") as f:
+                    f.write(txt)
+
+    # Use nixpkgs yq in Envoy 1.38+ bazel/repo.bzl.
+    replace_if_present(root, "bazel/repo.bzl", 'default = "@yq"', 'default = "@//bazel/nix:yq"')
+
+    # Strip emsdk and binary python_register_toolchains from repositories_extra.bzl.
+    replace_if_present(root, "bazel/repositories.bzl", '"@envoy//bazel:emsdk.patch"', "")
+    repos_extra = os.path.join(root, "bazel/repositories_extra.bzl")
+    if os.path.exists(repos_extra):
+        with open(repos_extra, "r") as f:
+            txt = f.read()
+        txt = txt.replace('load("@emsdk//:deps.bzl", emsdk_deps = "deps")\n', "")
+        txt = txt.replace("    emsdk_deps()\n", "")
+        txt = txt.replace('"py_repositories", "python_register_toolchains"', '"py_repositories"')
+        idx = txt.find("    python_register_toolchains(")
+        if idx != -1:
+            end = txt.find(")\n", idx)
+            if end != -1:
+                txt = txt[:idx] + txt[end + 2 :]
+        with open(repos_extra, "w") as f:
+            f.write(txt)
+
+    # Trim python_dependencies.bzl (keep system_python if Envoy's protobuf uses it).
+    py_deps = os.path.join(root, "bazel/python_dependencies.bzl")
+    orig_py_deps = open(py_deps).read() if os.path.exists(py_deps) else ""
+    with open(py_deps, "w") as f:
+        if "//bazel:system_python.bzl" in orig_py_deps:
+            f.write(
+                'load("@com_google_protobuf//bazel:system_python.bzl", "system_python")\n\n'
+                "def envoy_python_dependencies():\n"
+                "    system_python(\n"
+                '        name = "system_python",\n'
+                '        minimum_python_version = "3.7",\n'
+                "    )\n"
+            )
+        else:
+            f.write("def envoy_python_dependencies():\n    pass\n")
+
+    # Stub out dependency_imports_extra.bzl (dynamic_modules Rust SDK crate_universe).
+    di_extra = os.path.join(root, "bazel/dependency_imports_extra.bzl")
+    if os.path.exists(di_extra):
+        with open(di_extra, "w") as f:
+            f.write("def envoy_dependency_imports_extra():\n    pass\n")
+
+    # Trim dependency_imports.bzl while preserving version-specific parser_deps load
+    # (@com_google_cel_cpp in Envoy <=1.36 vs @cel-cpp in Envoy >=1.38).
+    di_path = os.path.join(root, "bazel/dependency_imports.bzl")
+    orig_di = open(di_path).read() if os.path.exists(di_path) else ""
+    cel_load = next(
+        (l for l in orig_di.splitlines() if "parser_deps" in l and l.startswith("load(")),
+        'load("@com_google_cel_cpp//bazel:deps.bzl", "parser_deps")',
+    )
+
+    rust_loads = ""
+    rust_calls = "    rules_rust_dependencies()\n"
+    if args.use_rust:
+        rust_loads = (
+            'load("@rules_rust//rust:defs.bzl", "rust_common")\n'
+            'load("@rules_rust//rust:repositories.bzl", "rules_rust_dependencies", "rust_register_toolchains", "rust_repository_set")\n'
+        )
+        rust_calls = (
+            "    rust_repository_set(\n"
+            '        name = "rust_linux_s390x",\n'
+            '        exec_triple = "s390x-unknown-linux-gnu",\n'
+            '        extra_target_triples = ["wasm32-unknown-unknown", "wasm32-wasi"],\n'
+            "        versions = [rust_common.default_version],\n"
+            "    )\n"
+            "    rules_rust_dependencies()\n"
+            "    rust_register_toolchains(\n"
+            '        extra_target_triples = ["wasm32-unknown-unknown", "wasm32-wasi"],\n'
+            "    )\n"
+        )
+    else:
+        rust_loads = 'load("@rules_rust//rust:repositories.bzl", "rules_rust_dependencies")\n'
+
+    with open(di_path, "w") as f:
+        f.write(
+            'load("@build_bazel_rules_apple//apple:repositories.bzl", "apple_rules_dependencies")\n'
+            f"{cel_load}\n"
+            'load("@io_bazel_rules_go//go:deps.bzl", "go_rules_dependencies")\n'
+            'load("@rules_cc//cc:extensions.bzl", "compatibility_proxy_repo")\n'
+            'load("@rules_foreign_cc//foreign_cc:repositories.bzl", "rules_foreign_cc_dependencies")\n'
+            'load("@rules_fuzzing//fuzzing:repositories.bzl", "rules_fuzzing_dependencies")\n'
+            'load("@rules_pkg//:deps.bzl", "rules_pkg_dependencies")\n'
+            'load("@rules_proto_grpc//:repositories.bzl", "rules_proto_grpc_toolchains")\n'
+            f"{rust_loads}\n"
+            "def envoy_dependency_imports(**kwargs):\n"
+            "    compatibility_proxy_repo()\n"
+            "    rules_foreign_cc_dependencies(\n"
+            "        register_default_tools = False,\n"
+            "        register_built_tools = False,\n"
+            "        register_preinstalled_tools = True,\n"
+            "    )\n"
+            "    go_rules_dependencies()\n"
+            "    rules_pkg_dependencies()\n"
+            f"{rust_calls}"
+            "    rules_fuzzing_dependencies(\n"
+            "        oss_fuzz = True,\n"
+            "        honggfuzz = False,\n"
+            "    )\n"
+            "    apple_rules_dependencies()\n"
+            "    parser_deps()\n"
+            "    rules_proto_grpc_toolchains()\n"
+        )
+
+    return 0
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
diff --git a/pkgs/by-name/po/pomerium/pomerium-envoy.nix b/pkgs/by-name/po/pomerium/pomerium-envoy.nix
new file mode 100644
index 000000000000..2a82496d7084
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/pomerium-envoy.nix
@@ -0,0 +1,289 @@
+{
+  lib,
+  bazel_7,
+  cacert,
+  cmake,
+  envoy,
+  fetchFromGitHub,
+  gn,
+  jdk21_headless,
+  jq,
+  libxcrypt,
+  linuxHeaders,
+  llvmPackages,
+  lndir,
+  ninja,
+  protoc-gen-validate,
+  python312,
+  stdenvAdapters,
+  writeShellScript,
+  yq-go,
+}:
+
+let
+  stdenv =
+    if llvmPackages.libcxxStdenv.hostPlatform.isLinux then
+      stdenvAdapters.useMoldLinker llvmPackages.libcxxStdenv
+    else
+      llvmPackages.libcxxStdenv;
+  version = "1.37.0-rc3-unstable-2026-10-01";
+  bazelCcCompiler =
+    if stdenv.buildPlatform.isDarwin then
+      if stdenv.buildPlatform.isAarch64 then "cc-compiler-darwin_arm64" else "cc-compiler-darwin_x86_64"
+    else if stdenv.buildPlatform.isAarch64 then
+      "cc-compiler-aarch64"
+    else
+      "cc-compiler-k8";
+
+  src = fetchFromGitHub {
+    owner = "pomerium";
+    repo = "envoy-custom";
+    rev = "8b998d0f6ff30a8243296168125a783c35772141";
+    hash = "sha256-xLekdqMJvveEuSil+WxFI91GAVE+NST+lFShf/ysm4U=";
+  };
+
+  patchEnvoyTree = writeShellScript "patch-envoy-tree" ''
+    exec ${python312.interpreter} ${./patch-envoy-tree.py} \
+      --python "${python312}/bin/python" \
+      --bash "${stdenv.shell}" \
+      --pgv-build "${./envoy-pgv.BUILD.bazel}" \
+      "$@"
+  '';
+
+  extraToolchains = [
+    "//bazel/nix:local_sh"
+    "//bazel/nix:jq_nix"
+    "@rules_foreign_cc//toolchains:preinstalled_cmake_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_ninja_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_make_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_autoconf_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_automake_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_m4_toolchain"
+    "@rules_foreign_cc//toolchains:preinstalled_pkgconfig_toolchain"
+    "@local_config_cc_toolchains//:all"
+  ];
+
+  commonCommandArgs = [
+    "--repository_disable_download"
+    "--repo_env=BAZEL_HTTP_RULES_URLS_AS_DEFAULT_CANONICAL_ID=0"
+    "--curses=no"
+    "-c"
+    "opt"
+    "--spawn_strategy=standalone"
+    "--noincompatible_strict_action_env"
+    "--repo_env=CC=${stdenv.cc}/bin/clang"
+    "--action_env=CMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "--cxxopt=-Wno-error"
+    "--cxxopt=-include"
+    "--cxxopt=cstdint"
+    "--per_file_copt=external/com_github_google_tcmalloc/.*@-Wno-changes-meaning"
+    "--verbose_failures"
+    "--define=force_libcpp=enabled"
+    "--@envoy//bazel:libc++=true"
+    "--incompatible_enable_cc_toolchain_resolution=true"
+    "--extra_toolchains=${lib.concatStringsSep "," extraToolchains}"
+    "--java_runtime_version=local_jdk"
+    "--tool_java_runtime_version=local_jdk"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--linkopt=-Wl,-z,noexecstack"
+    "--linkopt=-Wl,--build-id=sha1"
+    "--action_env=BAZEL_LINKLIBS=-lc++:-lc++abi"
+    "--action_env=BAZEL_LINKOPTS=-lm:-pthread"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--action_env=PATH"
+    "--host_action_env=PATH"
+    "--action_env=BAZEL_LINKLIBS=-lc++"
+    "--action_env=BAZEL_LINKOPTS=-lm"
+    "--action_env=SDKROOT"
+    "--host_action_env=SDKROOT"
+    "--action_env=DEVELOPER_DIR"
+    "--host_action_env=DEVELOPER_DIR"
+    "--action_env=NIX_CFLAGS_COMPILE"
+    "--host_action_env=NIX_CFLAGS_COMPILE"
+    "--action_env=NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt}"
+    "--host_action_env=NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt}"
+    "--action_env=NIX_CXXSTDLIB_COMPILE_${stdenv.cc.suffixSalt}"
+    "--host_action_env=NIX_CXXSTDLIB_COMPILE_${stdenv.cc.suffixSalt}"
+    "--action_env=NIX_LDFLAGS"
+    "--host_action_env=NIX_LDFLAGS"
+    "--action_env=NIX_LDFLAGS_${stdenv.cc.suffixSalt}"
+    "--host_action_env=NIX_LDFLAGS_${stdenv.cc.suffixSalt}"
+    "--macos_minimum_os=14.0"
+    "--host_macos_minimum_os=14.0"
+    "--host_copt=-mmacosx-version-min=14.0"
+    "--features=-layering_check"
+    "--host_features=-layering_check"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    "--define=tcmalloc=disabled"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gn
+    jdk21_headless
+    ninja
+    python312
+  ];
+
+  discoverDeps = writeShellScript "discover-deps-pomerium-envoy" ''
+    set -euo pipefail
+    export PATH="${
+      lib.makeBinPath (
+        [
+          bazel_7
+          stdenv.cc
+        ]
+        ++ nativeBuildInputs
+      )
+    }:$PATH"
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    export JAVA_HOME="${jdk21_headless.home}"
+    export CC="${stdenv.cc}/bin/cc"
+    export CXX="${stdenv.cc}/bin/c++"
+    exec ${python312.interpreter} ${envoy.discoverDepsScript} \
+      --bazel-target //:envoy \
+      ${
+        lib.escapeShellArgs (
+          map (f: "--bazel-flag=${f}") (
+            lib.filter (f: f != "--repository_disable_download") commonCommandArgs
+          )
+          ++ [
+            "--variant-flag="
+            "--variant-flag=--platforms=//bazel/nix:darwin_arm64 --extra_toolchains=//bazel/nix:darwin_arm64_cc_toolchain"
+          ]
+        )
+      } \
+      "$@"
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pomerium-envoy";
+  inherit version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./0001-envoy-use-system-toolchains.patch
+  ];
+
+  bazelRepoCache = envoy.mkRepoCache {
+    name = "pomerium-envoy-${version}-repo-cache";
+    depsFile = ./envoy-deps.json;
+  };
+
+  inherit nativeBuildInputs;
+  buildInputs = [
+    libxcrypt
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux linuxHeaders;
+
+  dontUseCmakeConfigure = true;
+  dontUseGnConfigure = true;
+  dontUseNinjaInstall = true;
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  env = {
+    JAVA_HOME = jdk21_headless.home;
+  };
+
+  postPatch = ''
+    rm -f .bazelversion
+    echo "${src.rev}" > SOURCE_VERSION
+
+    mkdir -p bazel/nix
+    substitute ${./envoy-bazel-nix.BUILD.bazel} bazel/nix/BUILD.bazel \
+      --subst-var-by bash "${stdenv.shell}" \
+      --subst-var-by cc_compiler "${bazelCcCompiler}"
+    ln -sf "${protoc-gen-validate}/bin/protoc-gen-validate" bazel/nix/protoc-gen-validate
+    ln -sf "${yq-go}/bin/yq" bazel/nix/yq
+    ln -sf "${jq}/bin/jq" bazel/nix/jq
+
+    substituteInPlace WORKSPACE \
+      --subst-var-by patch_envoy_tree "${patchEnvoyTree}" \
+      --replace-fail '"//patches/luajit:0001-libunwind-fde-offset.patch",' ""
+  '';
+
+  preBuildPhases = [ "preBuildPhase" ];
+
+  preBuildPhase =
+    lib.optionalString (finalAttrs.bazelRepoCache != null) ''
+      # repo_cache needs to be writable even in air-gapped builds
+      mkdir repo_cache
+      ${lndir}/bin/lndir -silent ${finalAttrs.bazelRepoCache}/repo_cache repo_cache
+    ''
+    + ''
+      true
+    '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+    export BAZEL_USE_CPP_ONLY_TOOLCHAIN=1
+    export USER=homeless-shelter
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt}="''${NIX_CFLAGS_COMPILE:-}"
+      export NIX_CXXSTDLIB_COMPILE_${stdenv.cc.suffixSalt}="''${NIX_CXXSTDLIB_COMPILE:-}"
+      export NIX_LDFLAGS_${stdenv.cc.suffixSalt}="''${NIX_LDFLAGS:-}"
+    ''}
+    echo repo_cache >> .bazelignore
+
+    {
+      echo "build --jobs=$NIX_BUILD_CORES"
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        for flag in $NIX_CFLAGS_COMPILE $NIX_CXXSTDLIB_COMPILE; do
+          echo "build --copt=$flag"
+          echo "build --host_copt=$flag"
+        done
+        for flag in $NIX_LDFLAGS; do
+          echo "build --linkopt=-Wl,$flag"
+          echo "build --host_linkopt=-Wl,$flag"
+        done
+      ''}
+    } >> user.bazelrc
+
+    ${bazel_7}/bin/bazel \
+      --server_javabase=${jdk21_headless.home} \
+      --batch \
+      build \
+      --repository_cache=repo_cache \
+      ${lib.escapeShellArgs commonCommandArgs} \
+      //:envoy
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 bazel-bin/envoy "$out/bin/envoy"
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit discoverDeps patchEnvoyTree;
+    updateScript = writeShellScript "update-pomerium-envoy" ''
+      set -euo pipefail
+      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+      exec ${python312.interpreter} ${./update-envoy.py} \
+        --discover-deps ${discoverDeps} \
+        "$@"
+    '';
+  };
+
+  meta = {
+    homepage = "https://github.com/pomerium/envoy-custom";
+    description = "Custom Envoy build with Pomerium extensions";
+    mainProgram = "envoy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lukegb ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/po/pomerium/update-envoy.py b/pkgs/by-name/po/pomerium/update-envoy.py
new file mode 100644
index 000000000000..95b5f7e93377
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/update-envoy.py
@@ -0,0 +1,113 @@
+#!/usr/bin/env python3
+"""Update script for pkgs/by-name/po/pomerium-envoy.
+
+Determines the target github.com/pomerium/envoy-custom revision from the
+currently packaged `pomerium` derivation's `go.mod`, updates version/rev/hash
+in package.nix, and invokes pomerium-envoy.discoverDeps to regenerate deps.json.
+"""
+
+import argparse
+import json
+import os
+import re
+import subprocess
+import urllib.request
+
+PKG_DIR = "pkgs/by-name/po/pomerium"
+PKG_NIX = os.path.join(PKG_DIR, "pomerium-envoy.nix")
+DEPS_JSON = os.path.join(PKG_DIR, "envoy-deps.json")
+
+
+def github_get_json(url: str) -> dict:
+    headers = {
+        "Accept": "application/vnd.github+json",
+        "User-Agent": "nixpkgs-pomerium-envoy-updater",
+    }
+    token = os.environ.get("GITHUB_TOKEN")
+    if token:
+        headers["Authorization"] = f"Bearer {token}"
+    req = urllib.request.Request(url, headers=headers)
+    with urllib.request.urlopen(req) as resp:
+        return json.load(resp)
+
+
+def prefetch_sri(url: str) -> str:
+    base32 = subprocess.check_output(
+        ["nix-prefetch-url", "--unpack", "--type", "sha256", url], text=True
+    ).strip().splitlines()[-1]
+    return subprocess.check_output(
+        ["nix", "hash", "to-sri", "--type", "sha256", base32], text=True
+    ).strip()
+
+
+def resolve_from_pomerium_gomod() -> tuple[str, str]:
+    """Return (version, rev) from pomerium.src/go.mod's envoy-custom requirement."""
+    pomerium_src = subprocess.check_output(
+        ["nix-build", "--no-out-link", "-A", "pomerium.src"], text=True
+    ).strip()
+    gomod = open(os.path.join(pomerium_src, "go.mod")).read()
+    m = re.search(r"github\.com/pomerium/envoy-custom\s+(v[^\s]+)", gomod)
+    if not m:
+        raise RuntimeError("Could not find github.com/pomerium/envoy-custom in pomerium go.mod")
+    mod_ver = m.group(1)
+
+    # Go pseudo-version: e.g. v1.37.0-rc3.0.20261001211751-8b998d0f6ff3
+    # or v0.0.0-20261001211751-8b998d0f6ff3
+    pseudo = re.match(
+        r"^v([0-9]+\.[0-9]+\.[0-9]+(?:-[^.\s]+)?)\.(?:0\.)?(\d{4})(\d{2})(\d{2})\d{6}-([0-9a-f]{12})$",
+        mod_ver,
+    ) or re.match(
+        r"^v([0-9]+\.[0-9]+\.[0-9]+)-(\d{4})(\d{2})(\d{2})\d{6}-([0-9a-f]{12})$",
+        mod_ver,
+    )
+    if pseudo:
+        base, yyyy, mm, dd, short_sha = pseudo.groups()
+        commit = github_get_json(
+            f"https://api.github.com/repos/pomerium/envoy-custom/commits/{short_sha}"
+        )
+        return f"{base}-unstable-{yyyy}-{mm}-{dd}", commit["sha"]
+
+    # Regular release tag: e.g. v1.38.9
+    ref = github_get_json(
+        f"https://api.github.com/repos/pomerium/envoy-custom/git/ref/tags/{mod_ver}"
+    )
+    obj = ref["object"]
+    rev = github_get_json(obj["url"])["object"]["sha"] if obj["type"] == "tag" else obj["sha"]
+    return mod_ver.lstrip("v"), rev
+
+
+def main() -> int:
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument(
+        "--discover-deps", required=True, help="Path to pomerium-envoy.discoverDeps script"
+    )
+    parser.add_argument("--skip-version-bump", action="store_true")
+    parser.add_argument("--force", action="store_true")
+    args = parser.parse_args()
+
+    if not args.skip_version_bump:
+        new_version, new_rev = resolve_from_pomerium_gomod()
+        txt = open(PKG_NIX).read()
+        old_rev_m = re.search(r'rev\s*=\s*"([0-9a-f]{40})";', txt)
+        if old_rev_m and old_rev_m.group(1) == new_rev and not args.force:
+            print(f"pomerium-envoy is already at {new_version} ({new_rev}).")
+            return 0
+
+        print(f"Updating pomerium-envoy to {new_version} ({new_rev})")
+        new_hash = prefetch_sri(
+            f"https://github.com/pomerium/envoy-custom/archive/{new_rev}.tar.gz"
+        )
+        txt = re.sub(r'(version\s*=\s*")[^"]+(";)', rf"\g<1>{new_version}\g<2>", txt, count=1)
+        txt = re.sub(r'(rev\s*=\s*")[0-9a-f]{40}(";)', rf"\g<1>{new_rev}\g<2>", txt, count=1)
+        txt = re.sub(r'(hash\s*=\s*")sha256-[^"]+(";)', rf"\g<1>{new_hash}\g<2>", txt, count=1)
+        with open(PKG_NIX, "w") as f:
+            f.write(txt)
+
+    subprocess.check_call(
+        [args.discover_deps, "--attr", "pomerium.envoy", "--deps-file", DEPS_JSON]
+    )
+    return 0
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
diff --git a/pkgs/by-name/po/pomerium/updater.sh b/pkgs/by-name/po/pomerium/updater.sh
index 4ba7ef103a74..a2f61087117f 100755
--- a/pkgs/by-name/po/pomerium/updater.sh
+++ b/pkgs/by-name/po/pomerium/updater.sh
@@ -17,3 +17,4 @@ fi
 popd
 nix-update pomerium --version $version
 nix-update pomerium --version=skip --subpackage ui
+"$(nix-build --no-out-link -A pomerium.envoy.updateScript)"
