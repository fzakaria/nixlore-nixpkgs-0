From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gvisor: build with Bazel and install the sidecar binaries
Date: Thu, 03 Dec 2026 22:53:40 +0000
Message-ID: <597243.patch.6eced4f25d53@nixpkgs.nixlore.dev>
In-Reply-To: <597243@nixpkgs.nixlore.dev>
References: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243/commits/6eced4f25d53450e88da15398d9cbed9c4e3d191
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gVisor has retired the `--sidecar-usage-policy` option and `runsc` no longer
embeds the sidecar binaries. This makes the `go` branch build currently in use
broken and incomplete, since three of the sidecar binaries are freestanding C
programs. Instead, we adopt the Bazel build configuration, modified to use
nixpkgs toolchains.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../gv/gvisor/nixpkgs-tools.BUILD.bazel       |  54 +++++
 pkgs/by-name/gv/gvisor/package.nix            | 218 +++++++++++++-----
 pkgs/by-name/gv/gvisor/update.sh              |  71 ++++--
 .../gv/gvisor/use-nixpkgs-toolchains.patch    |  90 ++++++++
 4 files changed, 362 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
 create mode 100644 pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch

diff --git a/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel b/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
new file mode 100644
index 000000000000..84edc10d6f43
--- /dev/null
+++ b/pkgs/by-name/gv/gvisor/nixpkgs-tools.BUILD.bazel
@@ -0,0 +1,54 @@
+# Build tools from nixpkgs, registered in place of the prebuilt binaries that
+# gVisor's Bazel modules download.
+
+load("@bazel_lib//lib/private:coreutils_toolchain.bzl", "coreutils_toolchain")
+load("@bazel_skylib//rules:native_binary.bzl", "native_binary")
+load("@bazel_skylib//rules/directory:directory.bzl", "directory")
+load("@bazel_skylib//rules/directory:subdirectory.bzl", "subdirectory")
+load("@com_google_protobuf//bazel/toolchains:proto_toolchain.bzl", "proto_toolchain")
+
+package(default_visibility = ["//visibility:public"])
+
+exports_files([
+    "bin/clang",
+    "go/VERSION",
+])
+
+coreutils_toolchain(
+    name = "coreutils",
+    binary = "bin/coreutils",
+)
+
+toolchain(
+    name = "coreutils_toolchain",
+    toolchain = ":coreutils",
+    toolchain_type = "@bazel_lib//lib:coreutils_toolchain_type",
+)
+
+native_binary(
+    name = "protoc_binary",
+    src = "bin/protoc",
+    out = "protoc",
+)
+
+# Also defines the `protoc_toolchain` toolchain target.
+proto_toolchain(
+    name = "protoc",
+    proto_compiler = ":protoc_binary",
+)
+
+directory(
+    name = "root",
+    srcs = glob(["clang-resource-dir/**"]),
+)
+
+subdirectory(
+    name = "clang_resource_dir",
+    parent = ":root",
+    path = "clang-resource-dir",
+)
+
+alias(
+    name = "clang",
+    actual = "bin/clang",
+)
diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index a393729a829c..872c353b72f7 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -1,101 +1,209 @@
 {
   lib,
+  stdenv,
   nixosTests,
-  buildGoModule,
+  buildBazelPackage,
+  bazel_9,
   fetchFromGitHub,
+  glibc,
+  go,
   iproute2,
   iptables,
+  jdk,
+  llvmPackages,
   makeWrapper,
   procps,
-  glibc,
+  protobuf_35,
+  runCommand,
+  runtimeShell,
+  uutils-coreutils,
 }:
 
-buildGoModule {
+let
+  # Module resolution reads MODULE.bazel files from the registry, so pin a
+  # snapshot of the Bazel Central Registry that contains every module version
+  # in gVisor's MODULE.bazel.lock.
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "d377fdfeac9e67577e8562324da34548ea27bc33";
+    hash = "sha256-mgl3nJsWenaPLF1+RL64IIspfgjPihP/KynOwXMBnVg=";
+  };
+
+  # A Bazel repository holding the build tools from nixpkgs. Upstream's
+  # module graph otherwise downloads a prebuilt Go SDK, protoc, coreutils and
+  # clang.
+  bazelTools = runCommand "gvisor-bazel-tools" { } ''
+    mkdir -p $out/bin $out/clang-resource-dir
+    cp ${./nixpkgs-tools.BUILD.bazel} $out/BUILD.bazel
+    touch $out/REPO.bazel
+
+    ln -s ${go}/share/go $out/go
+    ln -s ${lib.getExe' protobuf_35 "protoc"} $out/bin/protoc
+    ln -s ${lib.getExe' uutils-coreutils "uutils-coreutils"} $out/bin/coreutils
+    ln -s ${lib.getExe' llvmPackages.clang-unwrapped "clang"} $out/bin/clang
+    # BPF programs only need the compiler's builtin headers. Copy them so
+    # that Bazel globs regular files.
+    cp -r ${lib.getLib llvmPackages.clang-unwrapped}/lib/clang/${lib.versions.major llvmPackages.clang-unwrapped.version}/include \
+      $out/clang-resource-dir/include
+  '';
+in
+buildBazelPackage rec {
   pname = "gvisor";
   version = "20261116.0";
 
-  # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
-  # that can be used to build gvisor without bazel.
-  # For updates, you should stick to the commits labeled "Merge release-** (automated)"
-
   src = fetchFromGitHub {
-    owner = "google";
+    owner = "gvisor";
     repo = "gvisor";
-    rev = "3eadbee7083407d44e0a12b94a9fdf4e59293f93";
-    hash = "sha256-Box8bmhxjiRCIWh5/OBCljNd0/j+nVU48D+kFQAn4VU=";
+    tag = "release-${version}";
+    hash = "sha256-tB4ZzMMzIA32ftZ592qQ3DIQVMYTPvISc3kPhOwRink=";
   };
 
-  # Replace the placeholder with the actual path to ldconfig
+  patches = [
+    # Register the tools in bazelTools instead of downloaded binaries, and
+    # drop the toolchains hard-coded to Debian's /usr/bin cross-compilers so
+    # that Bazel autodetects the stdenv C compiler. The autodetected toolchain
+    # links C++ runtime libraries by default, which the vDSO opts out of.
+    ./use-nixpkgs-toolchains.patch
+  ];
+
   postPatch = ''
+    substituteInPlace MODULE.bazel \
+      --replace-fail '@nixpkgsBazelTools@' '${bazelTools}'
+
     substituteInPlace runsc/container/container.go \
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
-  '';
 
-  vendorHash = "sha256-TOKSscirbx+/17LYfDdNfoDS8E6aTLMbNAD0lMlqkn8=";
+    # runsc and every sidecar embed this version, and refuse to run each
+    # other when a release version does not match. The upstream script
+    # derives it from `git describe`.
+    cat > tools/workspace_status.sh <<EOF
+    #!${runtimeShell}
+    echo STABLE_VERSION release-${version}
+    EOF
+  '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  bazel = bazel_9;
 
-  env.CGO_ENABLED = 0;
+  bazelFlags = [
+    "--registry"
+    "file://${registry}"
+    # Disable the module mirror set in .bazelrc; modules come from the
+    # registry above.
+    "--module_mirrors="
+  ];
 
-  ldflags = [
-    "-s"
-    "-w"
+  bazelBuildFlags = [
+    "-c opt"
+    # Link Go binaries with `-s -w`; optimized builds otherwise keep the
+    # symbol table, which stdenv's `strip -S` does not remove.
+    "--strip=always"
   ];
 
-  subPackages = [
-    "runsc"
-    "shim"
+  bazelTargets = [ "//:release" ];
+
+  env = {
+    USE_BAZEL_VERSION = bazel_9.version;
+    # The vDSO embedded in gvisor_sentry is a shared object linked by Bazel;
+    # the self-rpath would put $out into it.
+    NIX_NO_SELF_RPATH = "1";
+  };
+
+  nativeBuildInputs = [
+    jdk
+    makeWrapper
   ];
 
-  postInstall = ''
-    # Needed for the 'runsc do' subcommand
-    wrapProgram $out/bin/runsc \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          iproute2
-          iptables
-          procps
-        ]
-      }
-    mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
-  '';
+  strictDeps = true;
 
-  # The go.mod that gVisor publishes is not `go mod tidy`-clean: it still
-  # carries requirements that are not imported by any built package (for
-  # example the Bazel-only `github.com/bazelbuild/rules_go`), which makes
-  # `go mod vendor` fail. Tidy the module in the fixed-output module
-  # derivation, carry the result along in the vendor directory, and restore it
-  # before the main build. Doing this at build time (instead of with a static
-  # patch) keeps the package updateable by the update bot.
-  overrideModAttrs = oldAttrs: {
-    # The main package's preBuild assumes vendor/ already exists. In the
-    # module derivation it runs before `go mod vendor`, so disable it there.
-    preBuild = "";
-    postPatch = (oldAttrs.postPatch or "") + ''
-      export GOCACHE=$TMPDIR/go-cache
-      export GOPATH=$TMPDIR/go
-      go mod tidy
+  # The archive is the same on every system, so that one hash can be computed
+  # on any machine.
+  fetchAttrs = {
+    # The build above fetches only the kernel headers for the machine's
+    # architecture; fetch those for every supported architecture.
+    postBuild = ''
+      fetchedHeaders=($bazelOut/external/llvm++kernel_headers+linux_kernel_headers_*)
+      if (( ''${#fetchedHeaders[@]} != 1 )) || [[ ! -d "''${fetchedHeaders[0]}" ]]; then
+        echo "expected one kernel headers repository, found: ''${fetchedHeaders[*]}" >&2
+        exit 1
+      fi
+      # The repository name is linux_kernel_headers_<arch>.<version>.
+      kernelVersion=''${fetchedHeaders[0]##*/}
+      kernelVersion=''${kernelVersion#*.}
+      for arch in x86 arm64; do
+        USER=homeless-shelter bazel \
+          --batch \
+          --output_base="$bazelOut" \
+          --output_user_root="$bazelUserRoot" \
+          fetch \
+          --curses=no \
+          "''${bazelFlagsArray[@]}" \
+          --repo="@@llvm++kernel_headers+linux_kernel_headers_$arch.$kernelVersion"
+      done
     '';
-    postBuild = (oldAttrs.postBuild or "") + ''
-      cp go.mod go.sum vendor/
+
+    preInstall = ''
+      # These contain absolute build paths and are regenerated offline.
+      rm -rf $bazelOut/external/gazelle++non_module_deps+bazel_gazelle_go_repository_cache
+      rm -rf $bazelOut/external/gazelle++non_module_deps+bazel_gazelle_go_repository_tools
+      # These refer to bazelTools and are recreated in the build.
+      rm -rf $bazelOut/external/+local_repository+nixpkgs_tools
+      rm -rf $bazelOut/external/rules_go++go_sdk+main___wrap_0
+      # Generated from the machine's architecture and regenerated offline.
+      rm -rf $bazelOut/external/{rules_go++go_sdk+go_toolchains,@rules_go++go_sdk+go_toolchains.marker}
     '';
+
+    hash = "sha256-8Ngg6bHt6QNDanx8XNgT27A1Z6Bim1C5c+FMEC+7KJ0=";
   };
 
-  preBuild = ''
-    chmod -R u+w vendor
-    cp vendor/go.mod vendor/go.sum .
-  '';
+  buildAttrs = {
+    # Scripts in the vendored repositories, such as rules_go's
+    # binary_wrapper.sh, start with `#!/usr/bin/env bash`.
+    preBuild = ''
+      patchShebangs --build "$bazelUserRoot/vendor_dir"
+    '';
+
+    # bazel-bin/release holds the installed layout: runsc and the shim at the
+    # top level, and the sidecar binaries (gvisor_sentry and others) in
+    # gvisor-bin/. runsc looks for gvisor-bin/ next to its own executable.
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 -t $out/bin \
+        bazel-bin/release/runsc \
+        bazel-bin/release/containerd-shim-runsc-v1
+      install -Dm755 -t $out/bin/gvisor-bin bazel-bin/release/gvisor-bin/*
+
+      runHook postInstall
+    '';
+
+    # wrapProgram keeps the real binary in $out/bin, so gvisor-bin/ is still
+    # next to the executable that runsc resolves through /proc/self/exe.
+    postInstall = ''
+      # Needed for the 'runsc do' subcommand
+      wrapProgram $out/bin/runsc \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            iproute2
+            iptables
+            procps
+          ]
+        }
+    '';
+  };
 
   passthru = {
+    inherit bazelTools registry;
     tests = { inherit (nixosTests) gvisor; };
     updateScript = ./update.sh;
   };
 
   meta = {
     description = "Application Kernel for Containers";
-    homepage = "https://github.com/google/gvisor";
+    homepage = "https://github.com/gvisor/gvisor";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ gpl ];
+    mainProgram = "runsc";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh
index 1614ac04b0d4..724a243887d3 100755
--- a/pkgs/by-name/gv/gvisor/update.sh
+++ b/pkgs/by-name/gv/gvisor/update.sh
@@ -1,11 +1,12 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash coreutils curl gnugrep gnused jq nix nix-update
+#!nix-shell -i bash -p bash coreutils curl gnugrep gnused jq nix
 
 set -euo pipefail
 
 pkg=gvisor
-repo=google/gvisor
+repo=gvisor/gvisor
 package_file=pkgs/by-name/gv/gvisor/package.nix
+fake_hash="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 
 curl_args=(--fail --silent --show-error --location)
 if [[ -n "${GITHUB_TOKEN:-}" ]]; then
@@ -17,25 +18,63 @@ latest_version=$(
   curl "${curl_args[@]}" "https://api.github.com/repos/$repo/releases/latest" \
     | jq -r '.tag_name | sub("^release-"; "")'
 )
-
-# The synthetic `go` branch is not tagged, so look its revision up separately.
-latest_rev=$(
-  curl "${curl_args[@]}" "https://api.github.com/repos/$repo/branches/go" \
-    | jq -r '.commit.sha'
-)
-
 current_version=$(grep -oP '(?<=version = ")[^"]*' "$package_file")
-current_rev=$(grep -oP '(?<=rev = ")[^"]*' "$package_file")
 
-if [[ "$current_version" == "$latest_version" && "$current_rev" == "$latest_rev" ]]; then
-  echo "$pkg is up to date: $current_version ($current_rev)"
+if [[ "$current_version" == "$latest_version" ]]; then
+  echo "$pkg is up to date: $current_version"
   exit 0
 fi
 
-echo "Updating $pkg $current_version ($current_rev) -> $latest_version ($latest_rev)"
+echo "Updating $pkg $current_version -> $latest_version"
+
+# Builds the given fixed-output attribute, whose hash must be wrong, and
+# prints the hash that Nix reports for it. Fails if the build fails for any
+# other reason; call it in a plain assignment so that `set -e` applies.
+reported_hash() {
+  local log hash
+  log=$(nix-build --no-out-link -A "$1" 2>&1 || true)
+  hash=$(grep -oP '(?<=got:)\s*sha256-\S+' <<< "$log" | tr -d '[:space:]' || true)
+  if [[ -z "$hash" ]]; then
+    tail -n 30 <<< "$log" >&2
+    echo "Error: could not compute the hash of $1" >&2
+    exit 1
+  fi
+  echo "$hash"
+}
+
+# Replaces the hash on the line after the line matching the given pattern.
+set_hash_after() {
+  sed -i "/$1/{n;s|hash = \"[^\"]*\";|hash = \"$2\";|}" "$package_file"
+}
+
+src_anchor='tag = "release-\${version}";'
 
 sed -i "s|^\([[:space:]]*version = \"\)[^\"]*\(\";\)|\1$latest_version\2|" "$package_file"
-sed -i "s|^\([[:space:]]*rev = \"\)[0-9a-f]\{40\}\(\";\)|\1$latest_rev\2|" "$package_file"
 
-# Only refresh the fixed-output hashes; version and rev were set above.
-nix-update "$pkg" --version=skip
+# Module resolution reads MODULE.bazel files from a pinned snapshot of the
+# Bazel Central Registry, which must contain every module version that the
+# new release requires.
+registry_rev=$(
+  curl "${curl_args[@]}" "https://api.github.com/repos/bazelbuild/bazel-central-registry/commits/main" \
+    | jq -r '.sha'
+)
+sed -i "/repo = \"bazel-central-registry\";/{n;s|rev = \"[0-9a-f]*\";|rev = \"$registry_rev\";|}" "$package_file"
+registry_anchor="rev = \"$registry_rev\";"
+set_hash_after "$registry_anchor" "$fake_hash"
+registry_hash=$(reported_hash "$pkg.registry")
+set_hash_after "$registry_anchor" "$registry_hash"
+
+set_hash_after "$src_anchor" "$fake_hash"
+src_hash=$(reported_hash "$pkg.src")
+set_hash_after "$src_anchor" "$src_hash"
+
+# The dependency archive is the same on every system, so this machine's
+# result is valid for all of them. Fetching uses the patched build
+# configuration, so this fails if use-nixpkgs-toolchains.patch no longer
+# applies.
+set_deps_hash() {
+  sed -i "/^  fetchAttrs = {/,/^  };/s|hash = \"[^\"]*\";|hash = \"$1\";|" "$package_file"
+}
+set_deps_hash "$fake_hash"
+deps_hash=$(reported_hash "$pkg.deps")
+set_deps_hash "$deps_hash"
diff --git a/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch b/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch
new file mode 100644
index 000000000000..3fca3ce90a8c
--- /dev/null
+++ b/pkgs/by-name/gv/gvisor/use-nixpkgs-toolchains.patch
@@ -0,0 +1,90 @@
+diff --git a/.bazelrc b/.bazelrc
+index 3ea07456f..75a8a2ece 100644
+--- a/.bazelrc
++++ b/.bazelrc
+@@ -69,6 +69,4 @@ build:aarch64 --crosstool_top=@crosstool//:toolchains
+ build:aarch64 --cpu=aarch64
+ build:aarch64 --platforms=//tools/bazeldefs:linux_arm64
+ 
+-# Use prebuilt protoc to speed up builds.
+-common --@com_google_protobuf//bazel/toolchains:prefer_prebuilt_protoc
+ common --incompatible_enable_proto_toolchain_resolution=true
+diff --git a/MODULE.bazel b/MODULE.bazel
+index c59259b36..096b933e3 100644
+--- a/MODULE.bazel
++++ b/MODULE.bazel
+@@ -393,17 +393,20 @@ img_pull(
+ )
+ 
+ ### Toolchains
+-register_toolchains("//:cc_toolchain_k8")
++# Build tools provided by nixpkgs: the Go SDK, protoc, coreutils for file
++# copies, and clang for BPF programs. The C/C++ toolchain is autodetected.
++local_repository = use_repo_rule("@bazel_tools//tools/build_defs/repo:local.bzl", "local_repository")
+ 
+-register_toolchains("//:cc_toolchain_aarch64")
++local_repository(
++    name = "nixpkgs_tools",
++    path = "@nixpkgsBazelTools@",
++)
++
++register_toolchains("@nixpkgs_tools//:all")
+ 
+ ### Go
+ go_sdk = use_extension("@io_bazel_rules_go//go:extensions.bzl", "go_sdk")
+-go_sdk.from_file(
+-    go_mod = "//:go.mod",
+-    patch_strip = 1,
+-    patches = ["//tools:go_types_memoize.patch"],
+-)
++go_sdk.wrap(root_file = "@nixpkgs_tools//:go/VERSION")
+ 
+ go_deps = use_extension("@bazel_gazelle//:extensions.bzl", "go_deps")
+ go_deps.from_file(go_mod = "//:go.mod")
+diff --git a/tools/bazeldefs/llvm/BUILD b/tools/bazeldefs/llvm/BUILD
+index 07184d7c7..30e306f4f 100644
+--- a/tools/bazeldefs/llvm/BUILD
++++ b/tools/bazeldefs/llvm/BUILD
+@@ -1,27 +1,15 @@
+-# Hermetic LLVM tools, which are only available in the Bazel build.
+-
+-load("@llvm//platforms:common.bzl", "SUPPORTED_EXECS")
+-load("@llvm//toolchain:selects.bzl", "platform_resource_dir")
+-
+ package(
+     default_applicable_licenses = ["//:license"],
+     default_visibility = ["//:sandbox"],
+     licenses = ["notice"],
+ )
+ 
+-# BPF uses the downloaded compiler and its matching resource directory.
+ alias(
+     name = "bpf_clang",
+-    actual = select({
+-        "@llvm//platforms/config:{}_{}".format(os, cpu): platform_resource_dir(os, cpu).same_package_label("bin/clang.exe" if os == "windows" else "bin/clang")
+-        for os, cpu in SUPPORTED_EXECS
+-    }),
++    actual = "@nixpkgs_tools//:clang",
+ )
+ 
+ alias(
+     name = "clang_resource_dir",
+-    actual = select({
+-        "@llvm//platforms/config:{}_{}".format(os, cpu): platform_resource_dir(os, cpu)
+-        for os, cpu in SUPPORTED_EXECS
+-    }),
++    actual = "@nixpkgs_tools//:clang_resource_dir",
+ )
+diff --git a/vdso/BUILD b/vdso/BUILD
+index 7f371d1e3..4e6b911fe 100644
+--- a/vdso/BUILD
++++ b/vdso/BUILD
+@@ -48,6 +48,8 @@ cc_binary(
+     features = [
+         "-coverage",
+         "-default_link_flags",
++        # Toolchains may add C++ runtime libraries, which the vDSO does not use.
++        "-default_link_libs",
+         "-pie",
+         # The vDSO is freestanding. Under ThinLTO, the C++ runtime's bitcode
+         # objects are added to the link and pull in libc symbols (stderr,
