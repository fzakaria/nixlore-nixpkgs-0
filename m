From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvisor: 20261116.0 -> 20261130.0
Date: Thu, 03 Dec 2026 22:53:41 +0000
Message-ID: <597243.patch.d39166dc2403@nixpkgs.nixlore.dev>
In-Reply-To: <597243@nixpkgs.nixlore.dev>
References: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243/commits/d39166dc240347d6aa189c32f22d9ed4ee1945ff
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is largely the result of running `update.sh`, with the exception of the
stub for the unused `spawn_binary` toolchain and hand-rebasing
`use-nixpkgs-toolchains.patch`.

Changelog: https://github.com/gvisor/gvisor/releases/tag/release-20261130.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel  | 15 +++++++++++++++
 pkgs/by-name/gv/gvisor/package.nix                | 12 +++++++++---
 .../gv/gvisor/use-nixpkgs-toolchains.patch        | 14 ++++++++++----
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel b/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
index 84edc10d6f43..a592fc1f5135 100644
--- a/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
+++ b/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
@@ -2,6 +2,7 @@
 # gVisor's Bazel modules download.
 
 load("@bazel_lib//lib/private:coreutils_toolchain.bzl", "coreutils_toolchain")
+load("@bazel_lib//lib/private:spawn_binary_toolchain.bzl", "spawn_binary_toolchain")
 load("@bazel_skylib//rules:native_binary.bzl", "native_binary")
 load("@bazel_skylib//rules/directory:directory.bzl", "directory")
 load("@bazel_skylib//rules/directory:subdirectory.bzl", "subdirectory")
@@ -25,6 +26,20 @@ toolchain(
     toolchain_type = "@bazel_lib//lib:coreutils_toolchain_type",
 )
 
+# run_binary resolves this optional toolchain but only runs it for targets
+# that capture stdout, which the release build has none of. Registering a
+# stub keeps bazel_lib's prebuilt binary from being fetched.
+spawn_binary_toolchain(
+    name = "spawn_binary",
+    bin = "bin/spawn-binary-unavailable",
+)
+
+toolchain(
+    name = "spawn_binary_toolchain",
+    toolchain = ":spawn_binary",
+    toolchain_type = "@bazel_lib//lib:spawn_binary_toolchain_type",
+)
+
 native_binary(
     name = "protoc_binary",
     src = "bin/protoc",
diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 872c353b72f7..569f088d5b96 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -42,6 +42,12 @@ let
     ln -s ${lib.getExe' protobuf_35 "protoc"} $out/bin/protoc
     ln -s ${lib.getExe' uutils-coreutils "uutils-coreutils"} $out/bin/coreutils
     ln -s ${lib.getExe' llvmPackages.clang-unwrapped "clang"} $out/bin/clang
+    cat > $out/bin/spawn-binary-unavailable <<EOF
+    #!${runtimeShell}
+    echo "Error: bazel_lib's spawn_binary is not available in this build" >&2
+    exit 1
+    EOF
+    chmod +x $out/bin/spawn-binary-unavailable
     # BPF programs only need the compiler's builtin headers. Copy them so
     # that Bazel globs regular files.
     cp -r ${lib.getLib llvmPackages.clang-unwrapped}/lib/clang/${lib.versions.major llvmPackages.clang-unwrapped.version}/include \
@@ -50,13 +56,13 @@ let
 in
 buildBazelPackage rec {
   pname = "gvisor";
-  version = "20261116.0";
+  version = "20261130.0";
 
   src = fetchFromGitHub {
     owner = "gvisor";
     repo = "gvisor";
     tag = "release-${version}";
-    hash = "sha256-tB4ZzMMzIA32ftZ592qQ3DIQVMYTPvISc3kPhOwRink=";
+    hash = "sha256-1UqSlFFFLEz+yzoOdbKytu6eYPsgwTUZ0/8YesR2+ng=";
   };
 
   patches = [
@@ -153,7 +159,7 @@ buildBazelPackage rec {
       rm -rf $bazelOut/external/{rules_go++go_sdk+go_toolchains,@rules_go++go_sdk+go_toolchains.marker}
     '';
 
-    hash = "sha256-8Ngg6bHt6QNDanx8XNgT27A1Z6Bim1C5c+FMEC+7KJ0=";
+    hash = "sha256-QyDjZJhjsgs2LrLDi72ecLikrmwESllpdj9xdlB2PYE=";
   };
 
   buildAttrs = {
diff --git a/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch b/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch
index 3fca3ce90a8c..fb6ecd27518c 100644
--- a/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch
+++ b/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch
@@ -1,8 +1,8 @@
 diff --git a/.bazelrc b/.bazelrc
-index 3ea07456f..75a8a2ece 100644
+index 3dab1843e..f7854d664 100644
 --- a/.bazelrc
 +++ b/.bazelrc
-@@ -69,6 +69,4 @@ build:aarch64 --crosstool_top=@crosstool//:toolchains
+@@ -72,6 +72,4 @@ build:aarch64 --crosstool_top=@crosstool//:toolchains
  build:aarch64 --cpu=aarch64
  build:aarch64 --platforms=//tools/bazeldefs:linux_arm64
  
@@ -10,10 +10,10 @@ index 3ea07456f..75a8a2ece 100644
 -common --@com_google_protobuf//bazel/toolchains:prefer_prebuilt_protoc
  common --incompatible_enable_proto_toolchain_resolution=true
 diff --git a/MODULE.bazel b/MODULE.bazel
-index c59259b36..096b933e3 100644
+index 7a3d97678..6837eb585 100644
 --- a/MODULE.bazel
 +++ b/MODULE.bazel
-@@ -393,17 +393,20 @@ img_pull(
+@@ -443,19 +443,24 @@ img_pull(
  )
  
  ### Toolchains
@@ -33,11 +33,17 @@ index c59259b36..096b933e3 100644
  ### Go
  go_sdk = use_extension("@io_bazel_rules_go//go:extensions.bzl", "go_sdk")
 -go_sdk.from_file(
+-    name = "go_sdk",
 -    go_mod = "//:go.mod",
 -    patch_strip = 1,
 -    patches = ["//tools:go_types_memoize.patch"],
 -)
+-use_repo(go_sdk, "go_sdk")
 +go_sdk.wrap(root_file = "@nixpkgs_tools//:go/VERSION")
++
++# The wrap tag cannot be named; expose the extension's repository for it
++# under the name that the rest of the build uses.
++use_repo(go_sdk, go_sdk = "main___wrap_0")
  
  go_deps = use_extension("@bazel_gazelle//:extensions.bzl", "go_deps")
  go_deps.from_file(go_mod = "//:go.mod")
