From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] pdfium: init at 7749
Date: Mon, 27 Apr 2026 04:31:45 +0000
Message-ID: <513864.patch.68fc2c8dabfc@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/68fc2c8dabfc64f1a1470bdf359b420f264ea47b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 .../pd/pdfium/clang-pre-23-compat.patch       |  27 ++
 .../pd/pdfium/ffp-contract-off-with-gcc.patch |  33 ++
 pkgs/by-name/pd/pdfium/package.nix            | 321 ++++++++++++++++++
 .../pd/pdfium/pkg-config-absolute-paths.patch |  14 +
 .../pd/pdfium/pkg-config-non-linux.patch      |  19 ++
 pkgs/by-name/pd/pdfium/sources.json           |  37 ++
 .../pd/pdfium/thin-archive-no-lld.patch       |  13 +
 pkgs/by-name/pd/pdfium/update.sh              | 168 +++++++++
 .../pd/pdfium/use-system-clang-runtime.patch  |  18 +
 .../pdfium/use-system-libcxx-hardening.patch  |   9 +
 10 files changed, 659 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
 create mode 100644 pkgs/by-name/pd/pdfium/ffp-contract-off-with-gcc.patch
 create mode 100644 pkgs/by-name/pd/pdfium/package.nix
 create mode 100644 pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
 create mode 100644 pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
 create mode 100644 pkgs/by-name/pd/pdfium/sources.json
 create mode 100644 pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
 create mode 100755 pkgs/by-name/pd/pdfium/update.sh
 create mode 100644 pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
 create mode 100644 pkgs/by-name/pd/pdfium/use-system-libcxx-hardening.patch

diff --git a/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
new file mode 100644
index 000000000000..1f71ec70d23d
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
@@ -0,0 +1,27 @@
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -613,12 +613,6 @@
+       ]
+     }
+
+-    # The performance improvement does not seem worth the risk. See
+-    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
+-    # for discussion.
+-    if (!is_wasm) {
+-      cflags += [ "-fno-lifetime-dse" ]
+-    }
+
+     # TODO(hans): Remove this once Clang generates better optimized debug info
+     # by default. https://crbug.com/765793
+@@ -1881,11 +1875,6 @@
+       "-fsanitize=array-bounds",
+       "-fsanitize-trap=array-bounds",
+
+-      # Some code users feature detection to determine if UBSAN (or any
+-      # sanitizer) is enabled, they then do expensive debug like operations. We
+-      # want to suppress this behaviour since we want to keep performance costs
+-      # as low as possible while having these checks.
+-      "-fsanitize-ignore-for-ubsan-feature=array-bounds",
+
+       # Because we've enabled array-bounds sanitizing we also want to suppress
+       # the related warning about "unsafe-buffer-usage-in-static-sized-array",
diff --git a/pkgs/by-name/pd/pdfium/ffp-contract-off-with-gcc.patch b/pkgs/by-name/pd/pdfium/ffp-contract-off-with-gcc.patch
new file mode 100644
index 000000000000..d31d6d224c5f
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/ffp-contract-off-with-gcc.patch
@@ -0,0 +1,33 @@
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -578,6 +578,14 @@ config("compiler") {
+     }
+   }
+-
++
++  # TODO(crbug.com/40192287): Investigate why/if this should be needed.
++  # Keep this outside the Clang-only block so GCC uses the same behavior.
++  if (is_win) {
++    cflags += [ "/clang:-ffp-contract=off" ]
++  } else {
++    cflags += [ "-ffp-contract=off" ]
++  }
++
+   # Clang-specific compiler flags setup.
+   # ------------------------------------
+   if (is_clang) {
+@@ -644,13 +652,6 @@ config("compiler") {
+       }
+     }
+-
+-    # TODO(crbug.com/40192287): Investigate why/if this should be needed.
+-    if (is_win) {
+-      cflags += [ "/clang:-ffp-contract=off" ]
+-    } else {
+-      cflags += [ "-ffp-contract=off" ]
+-    }
+-
++
+     # Enable ELF CREL (see crbug.com/357878242) for all platforms that use ELF.
+     # TODO(crbug.com/376278218): This causes segfault on Linux ARM builds.
+     # It also causes segfault on Linux s390x:
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
new file mode 100644
index 000000000000..1cda63b93019
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -0,0 +1,321 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  freetype,
+  gclient2nix,
+  glib,
+  gn,
+  harfbuzz,
+  icu,
+  lcms2,
+  libjpeg,
+  libpng,
+  libtiff,
+  llvmPackages,
+  ninja,
+  openjpeg,
+  pkg-config,
+  python3,
+  symlinkJoin,
+  xcodebuild,
+  zlib,
+}:
+
+let
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+
+  versionInfo = sources.version;
+
+  version = toString versionInfo.build;
+  chromiumSrcRef = "refs/branch-heads/${version}";
+
+  gclientDeps = gclient2nix.importGclientDeps {
+    "src" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://pdfium.googlesource.com/pdfium";
+        rev = "refs/heads/chromium/${version}";
+        inherit (sources.pdfium) hash;
+      };
+    };
+
+    "src/build" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/build.git";
+        inherit (sources.build) rev hash;
+      };
+    };
+
+    "src/third_party/abseil-cpp" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp";
+        inherit (sources.abseil) rev hash;
+      };
+    };
+
+    "src/third_party/fast_float/src" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float";
+        inherit (sources.fastFloat) rev hash;
+      };
+    };
+
+    "src/third_party/simdutf" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/third_party/simdutf";
+        inherit (sources.simdutf) rev hash;
+      };
+    };
+
+    "src/third_party/test_fonts" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/third_party/test_fonts";
+        inherit (sources.testFonts) rev hash;
+      };
+    };
+  };
+
+  generateShimHeaders = fetchzip {
+    url = "https://chromium.googlesource.com/chromium/src/+archive/${chromiumSrcRef}/tools/generate_shim_headers.tar.gz";
+    inherit (sources.generateShimHeaders) hash;
+    stripRoot = false;
+  };
+
+  chromiumBuildtools = fetchzip {
+    url = "https://chromium.googlesource.com/chromium/src/+archive/${chromiumSrcRef}/buildtools.tar.gz";
+    inherit (sources.chromiumBuildtools) hash;
+    stripRoot = false;
+  };
+
+  chromiumCpu =
+    platform:
+    if platform.isx86_64 then
+      "x64"
+    else if platform.isAarch64 then
+      "arm64"
+    else
+      throw "unsupported CPU for pdfium";
+  chromiumToolchain =
+    if stdenv.hostPlatform.isLinux then
+      "//build/toolchain/linux/unbundle:default"
+    else if stdenv.hostPlatform.isDarwin then
+      "//build/toolchain/mac:clang_${chromiumCpu stdenv.hostPlatform}"
+    else
+      throw "unsupported platform for pdfium";
+  clangMajor = builtins.head (lib.splitVersion (lib.getVersion stdenv.cc.cc));
+
+  chromiumClang = symlinkJoin {
+    name = "chromium-clang-${lib.getVersion stdenv.cc.cc}";
+    paths = [
+      stdenv.cc.cc.libllvm
+      stdenv.cc
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdfium";
+  inherit version gclientDeps;
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  sourceRoot = "src";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # Drop Clang flags that older nixpkgs Clang does not support.
+    ./clang-pre-23-compat.patch
+    # Apply PDFium's floating-point contraction setting to GCC too.
+    ./ffp-contract-off-with-gcc.patch
+    # Let the wrapped nixpkgs Clang provide its compiler runtime.
+    ./use-system-clang-runtime.patch
+    # Let the nixpkgs compiler wrapper configure system libc++ hardening.
+    ./use-system-libcxx-hardening.patch
+    # Keep thin archives linkable when Linux Clang builds use the system linker.
+    ./thin-archive-no-lld.patch
+    # Let Chromium's pkg-config helper run on non-Linux hosts.
+    ./pkg-config-non-linux.patch
+    # Keep /nix/store paths out of the macOS SDK sysroot rewrite.
+    ./pkg-config-absolute-paths.patch
+  ];
+
+  nativeBuildInputs = [
+    gclient2nix.gclientUnpackHook
+    gn
+    ninja
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcodebuild
+  ];
+
+  buildInputs = [
+    freetype
+    glib
+    harfbuzz
+    icu
+    lcms2
+    libjpeg
+    libpng
+    libtiff
+    openjpeg
+    zlib
+  ];
+
+  postPatch = ''
+    substituteInPlace BUILD.gn \
+      --replace-fail 'component("pdfium")' 'shared_library("pdfium")'
+
+    substituteInPlace public/fpdfview.h \
+      --replace-fail '#if defined(COMPONENT_BUILD)' '#if defined(COMPONENT_BUILD) || defined(FPDF_IMPLEMENTATION)'
+
+    mkdir -p third_party/icu
+    cp build/linux/unbundle/icu.gn third_party/icu/BUILD.gn
+
+    install -Dm644 ${generateShimHeaders}/generate_shim_headers.py \
+      tools/generate_shim_headers/generate_shim_headers.py
+
+    echo 'build_with_chromium = false' > build/config/gclient_args.gni
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    patchShebangs --build build/toolchain/apple/linker_driver.py
+  ''
+  + lib.optionalString stdenv.cc.isClang ''
+    # Clang builds still load helper targets from Chromium's buildtools tree
+    # even when PDFium links against the system libc++.
+    mkdir -p buildtools
+    cp -r ${chromiumBuildtools}/. buildtools
+  '';
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Chromium's unbundle host toolchain reads BUILD_* directly from the
+    # environment rather than discovering the wrappers itself.
+    export BUILD_CC="$CC"
+    export BUILD_CXX="$CXX"
+    export BUILD_AR="$AR"
+    export BUILD_NM="$NM"
+  '';
+
+  gnFlags = [
+    # Build a release-style shared library rather than GN's default
+    # unofficial debug configuration.
+    "is_debug=false"
+
+    # Chromium's custom_toolchain is the target/default toolchain. For native
+    # Linux, unbundle expects host_toolchain to be the same :default toolchain;
+    # only cross builds switch it to :host for build-machine tools.
+    "custom_toolchain=\"${chromiumToolchain}\""
+    "host_toolchain=\"${chromiumToolchain}\""
+
+    # Upstream's PDFium checkout defaults to Chromium sysroots and in-tree
+    # libc++, neither of which exists in this minimal nixpkgs build.
+    "use_sysroot=false"
+    "use_custom_libcxx=false"
+    "use_custom_libcxx_for_host=false"
+
+    # Nixpkgs GCC and Clang emit diagnostics that Chromium's own toolchain does
+    # not, so do not promote warnings to errors.
+    "treat_warnings_as_errors=false"
+
+    # Keep the build lean and avoid pulling V8 or PartitionAlloc into the
+    # dependency set.
+    "pdf_enable_v8=false"
+    "pdf_use_partition_alloc=false"
+
+    # Prefer system libraries when PDFium already supports that mode.
+    "pdf_bundle_freetype=false"
+    "use_system_freetype=true"
+    "use_system_libjpeg=true"
+    "use_system_lcms2=true"
+    "use_system_libopenjpeg2=true"
+    "use_system_libpng=true"
+    "use_system_libtiff=true"
+    "use_system_zlib=true"
+    "use_system_harfbuzz=true"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Match the deployment target used by nixpkgs' Darwin libraries.
+    "mac_deployment_target=\"${stdenv.hostPlatform.darwinMinVersion}\""
+    "mac_min_system_version=\"${stdenv.hostPlatform.darwinMinVersion}\""
+
+    # Keep the Apple toolchain on the system linker for now.
+    "use_lld=false"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) [
+    # Wrapped nixpkgs Clang rejects Chromium's -fuse-ld=lld path.
+    "use_lld=false"
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    # Chromium's raw-ptr/find-bad-constructs/unsafe-buffers plugins are built
+    # into Chromium's own Clang, not generic nixpkgs or Apple Clang.
+    "clang_use_chrome_plugins=false"
+
+    # We still compile via CC/CXX from the unbundle toolchain, but Clang-
+    # specific GN configs expect a Chromium-style filesystem layout with
+    # headers, LLVM tools, and compiler-rt under a single root.
+    "clang_base_path=\"${chromiumClang}\""
+    "clang_version=\"${clangMajor}\""
+  ]
+  ++ lib.optionals (!stdenv.cc.isClang) [
+    "is_clang=false"
+  ];
+
+  ninjaFlags = [ "pdfium" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $dev/include $out/lib
+
+    cp -r ../../public $dev/include/
+    install -m0644 libpdfium${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -id \
+        "$out/lib/libpdfium${stdenv.hostPlatform.extensions.sharedLibrary}" \
+        "$out/lib/libpdfium${stdenv.hostPlatform.extensions.sharedLibrary}"
+    ''}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit versionInfo;
+    fullVersion = lib.concatStringsSep "." (
+      map toString [
+        versionInfo.major
+        versionInfo.minor
+        versionInfo.build
+        versionInfo.patch
+      ]
+    );
+  };
+
+  meta = {
+    description = "Open-source PDF rendering library";
+    homepage = "https://pdfium.googlesource.com/pdfium/";
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        bsd3
+        mit
+      ];
+    maintainers = with lib.maintainers; [ booxter ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch b/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
new file mode 100644
index 000000000000..1187eb5acfc6
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
@@ -0,0 +1,14 @@
+--- a/build/config/linux/pkg-config.py
++++ b/build/config/linux/pkg-config.py
+@@ -96,8 +96,10 @@
+
+ def RewritePath(path, strip_prefix, sysroot):
+   """Rewrites a path by stripping the prefix and prepending the sysroot."""
+   if os.path.isabs(path) and not path.startswith(sysroot):
+-    if path.startswith(strip_prefix):
++    if strip_prefix and path.startswith(strip_prefix):
+       path = path[len(strip_prefix):]
++    elif path != '/usr' and not path.startswith('/usr/'):
++      return path
+     path = path.lstrip('/')
+     return os.path.join(sysroot, path)
diff --git a/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
new file mode 100644
index 000000000000..748dc8696d3c
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
@@ -0,0 +1,19 @@
+--- a/build/config/linux/pkg-config.py
++++ b/build/config/linux/pkg-config.py
+@@ -122,16 +122,6 @@
+                     dest='version_as_components')
+   (options, args) = parser.parse_args()
+
+-  # If this is run on non-Linux platforms, just return nothing and indicate
+-  # success. This allows us to "kind of emulate" a Linux build from other
+-  # platforms.
+-  if "linux" not in sys.platform:
+-    if options.libdir:
+-      sys.stdout.write("")
+-      return 0
+-    print("[[],[],[],[],[]]")
+-    return 0
+-
+   # Make a list of regular expressions to strip out.
+   strip_out = []
+   if options.strip_out != None:
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
new file mode 100644
index 000000000000..ece1fb758b0c
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -0,0 +1,37 @@
+{
+  "version": {
+    "major": 148,
+    "minor": 0,
+    "build": 7749,
+    "patch": 2
+  },
+  "pdfium": {
+    "hash": "sha256-RMkVffwjC8W4YwjlssNIWX1n2CAl97kE7z11yuzMX2o="
+  },
+  "build": {
+    "rev": "c9202dd8ca1d4255bd9e505988b945746ddb378a",
+    "hash": "sha256-ovdPiQ4i2sFzjiwG8vZAWVaFQ03OXNB9ZdUULU2/q9g="
+  },
+  "chromiumBuildtools": {
+    "hash": "sha256-BvGCdJ3EgUZX6MC3jf86YNl4LzUxpxiptCEBv3bqBIo="
+  },
+  "abseil": {
+    "rev": "2a7d49fc392cad55159d68d98aa3648bc89795d3",
+    "hash": "sha256-dz2DA+bw/QQcfI9d9AKP7dn0eW0aAnhH+RmSStKS/hY="
+  },
+  "fastFloat": {
+    "rev": "cb1d42aaa1e14b09e1452cfdef373d051b8c02a4",
+    "hash": "sha256-CG5je117WYyemTe5PTqznDP0bvY5TeXn8Vu1Xh5yUzQ="
+  },
+  "generateShimHeaders": {
+    "hash": "sha256-tqhnqYoQeXUTN7OSSVwchpEkGJwhCUSk8TG8LUgrHdg="
+  },
+  "testFonts": {
+    "rev": "7f51783942943e965cd56facf786544ccfc07713",
+    "hash": "sha256-gBnAOW/X2R13AP9507uPsvQ4A2ZUPbvzFcg3Neu3DT8="
+  },
+  "simdutf": {
+    "rev": "f7356eed293f8208c40b3c1b344a50bd70971983",
+    "hash": "sha256-l0VPVhfabaMx0oJphFjA9S1LVtavWFZ4w3btW7avCDY="
+  }
+}
diff --git a/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch b/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
new file mode 100644
index 000000000000..26f65d725247
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
@@ -0,0 +1,13 @@
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index 877728afe3b..53a7f7e62d9 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -2596,7 +2596,7 @@
+ # 2. Remove the thin_archive config, so that the .a file actually contains all
+ #    .o files, instead of just references to .o files in the build directoy
+ config("thin_archive") {
+-  if ((is_apple && use_lld) || (is_linux && !is_clang) || current_os == "aix") {
++  if ((is_apple && use_lld) || (is_linux && (!is_clang || !use_lld)) || current_os == "aix") {
+     # The macOS and iOS linker ld64.ldd doesn't support thin archive without
+     # symbol table, gcc on linux also throws the error `archive has no index`.
+     # AIX does support -s option, not -S option.
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
new file mode 100755
index 000000000000..2d0f52a70639
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -0,0 +1,168 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils curl gawk git gnused gnutar jq nix
+
+set -euo pipefail
+
+script_dir=$(cd -- "$(dirname "$0")" >/dev/null 2>&1 && pwd -P)
+repo_root=$(git -C "$script_dir" rev-parse --show-toplevel)
+sources_file="$script_dir/sources.json"
+chromium_git_url="https://chromium.googlesource.com"
+
+resolve_latest_version() {
+  git ls-remote --refs https://pdfium.googlesource.com/pdfium 'refs/heads/chromium/*' \
+    | awk -F/ '/refs\/heads\/chromium\/[0-9]+$/ { print $NF }' \
+    | sort -n \
+    | tail -1
+}
+
+prefetch() {
+  local kind=$1
+  local url=$2
+  local -a args=(--extra-experimental-features nix-command store prefetch-file --json)
+
+  case $kind in
+    archive) args+=(--unpack) ;;
+    file) ;;
+    *)
+      echo "unsupported prefetch kind: $kind" >&2
+      exit 1
+      ;;
+  esac
+
+  nix "${args[@]}" "$url"
+}
+
+prefetch_archive_hash() {
+  prefetch archive "$1" | jq -er '.hash'
+}
+
+prefetch_subdir_archive_hash() (
+  local url=$1
+  local archive
+  local tmp
+
+  tmp=$(mktemp -d)
+  trap 'rm -rf "$tmp"' EXIT
+
+  archive=$(prefetch file "$url" | jq -er '.storePath')
+  # Gitiles subdirectory archives do not hash like fetchzip with
+  # stripRoot = false when passed directly to `nix store prefetch-file
+  # --unpack`, so hash the extracted tree instead.
+  tar -xzf "$archive" -C "$tmp"
+  nix --extra-experimental-features nix-command hash path "$tmp"
+)
+
+extract_deps_rev() {
+  local deps_file=$1
+  local key=$2
+  sed -n "s/^  '${key}': '\\([0-9a-f]\\+\\)',$/\\1/p" "$deps_file"
+}
+
+target_version=${1:-$(resolve_latest_version)}
+if [[ ! $target_version =~ ^[0-9]+$ ]]; then
+  echo "invalid PDFium build number: $target_version" >&2
+  exit 1
+fi
+echo "target build: $target_version"
+
+pdfium_url="https://pdfium.googlesource.com/pdfium/+archive/refs/heads/chromium/${target_version}.tar.gz"
+pdfium_prefetch=$(prefetch archive "$pdfium_url")
+pdfium_hash=$(jq -er '.hash' <<< "$pdfium_prefetch")
+pdfium_src=$(jq -er '.storePath' <<< "$pdfium_prefetch")
+
+deps_file="$pdfium_src/DEPS"
+build_rev=$(extract_deps_rev "$deps_file" build_revision)
+abseil_rev=$(extract_deps_rev "$deps_file" abseil_revision)
+fast_float_rev=$(extract_deps_rev "$deps_file" fast_float_revision)
+test_fonts_rev=$(extract_deps_rev "$deps_file" test_fonts_revision)
+simdutf_rev=$(extract_deps_rev "$deps_file" simdutf_revision)
+
+for dep_var in build_rev abseil_rev fast_float_rev test_fonts_rev simdutf_rev; do
+  if [[ -z ${!dep_var} ]]; then
+    echo "failed to extract $dep_var from $deps_file" >&2
+    exit 1
+  fi
+done
+
+chromium_version=$(
+  curl -sSfL "${chromium_git_url}/chromium/src/+/refs/branch-heads/${target_version}/chrome/VERSION?format=TEXT" \
+    | base64 -d
+)
+major=$(sed -n 's/^MAJOR=//p' <<< "$chromium_version")
+minor=$(sed -n 's/^MINOR=//p' <<< "$chromium_version")
+build=$(sed -n 's/^BUILD=//p' <<< "$chromium_version")
+patch=$(sed -n 's/^PATCH=//p' <<< "$chromium_version")
+
+for version_var in major minor build patch; do
+  if [[ -z ${!version_var} ]]; then
+    echo "failed to extract $version_var from Chromium chrome/VERSION" >&2
+    exit 1
+  fi
+done
+
+build_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/build.git/+archive/${build_rev}.tar.gz")
+chromium_buildtools_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/buildtools.tar.gz")
+abseil_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/abseil-cpp/+archive/${abseil_rev}.tar.gz")
+fast_float_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/fastfloat/fast_float/+archive/${fast_float_rev}.tar.gz")
+generate_shim_headers_hash=$(prefetch_subdir_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/tools/generate_shim_headers.tar.gz")
+test_fonts_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/test_fonts/+archive/${test_fonts_rev}.tar.gz")
+simdutf_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/simdutf/+archive/${simdutf_rev}.tar.gz")
+
+tmp=$(mktemp "$script_dir/.sources.json.XXXXXX")
+trap 'rm -f "$tmp"' EXIT
+
+jq -n \
+  --argjson major "$major" \
+  --argjson minor "$minor" \
+  --argjson build "$build" \
+  --argjson patch "$patch" \
+  --arg pdfium_hash "$pdfium_hash" \
+  --arg build_rev "$build_rev" \
+  --arg build_hash "$build_hash" \
+  --arg chromium_buildtools_hash "$chromium_buildtools_hash" \
+  --arg abseil_rev "$abseil_rev" \
+  --arg abseil_hash "$abseil_hash" \
+  --arg fast_float_rev "$fast_float_rev" \
+  --arg fast_float_hash "$fast_float_hash" \
+  --arg generate_shim_headers_hash "$generate_shim_headers_hash" \
+  --arg test_fonts_rev "$test_fonts_rev" \
+  --arg test_fonts_hash "$test_fonts_hash" \
+  --arg simdutf_rev "$simdutf_rev" \
+  --arg simdutf_hash "$simdutf_hash" \
+  '{
+    version: {
+      major: $major,
+      minor: $minor,
+      build: $build,
+      patch: $patch
+    },
+    pdfium: { hash: $pdfium_hash },
+    build: {
+      rev: $build_rev,
+      hash: $build_hash
+    },
+    chromiumBuildtools: { hash: $chromium_buildtools_hash },
+    abseil: {
+      rev: $abseil_rev,
+      hash: $abseil_hash
+    },
+    fastFloat: {
+      rev: $fast_float_rev,
+      hash: $fast_float_hash
+    },
+    generateShimHeaders: { hash: $generate_shim_headers_hash },
+    testFonts: {
+      rev: $test_fonts_rev,
+      hash: $test_fonts_hash
+    },
+    simdutf: {
+      rev: $simdutf_rev,
+      hash: $simdutf_hash
+    }
+  }' > "$tmp"
+
+mv "$tmp" "$sources_file"
+trap - EXIT
+
+nix-instantiate "$repo_root" -A pdfium >/dev/null
+echo "updated $sources_file"
diff --git a/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch b/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
new file mode 100644
index 000000000000..6a856518b6e1
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
@@ -0,0 +1,18 @@
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index 58d3a1788e6d2..bf834504367d7 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -1989,13 +1989,3 @@ config("runtime_library") {
+-  # Rust and C++ both provide intrinsics for LLVM to call for math operations. We
+-  # want to use the C++ intrinsics, not the ones in the Rust compiler_builtins
+-  # library. The Rust symbols are marked as weak, so that they can be replaced by
+-  # the C++ symbols. This config ensures the C++ symbols exist and are strong in
+-  # order to cause that replacement to occur by explicitly linking in clang's
+-  # compiler-rt library.
+-  if (is_clang && !(is_a_target_toolchain && is_cronet_build)) {
+-    configs += [ "//build/config/clang:compiler_builtins" ]
+-  }
+-
+   # TODO(crbug.com/40570904): Come up with a better name for is POSIX + Fuchsia
+   # configuration.
+   if (is_posix || is_fuchsia) {
diff --git a/pkgs/by-name/pd/pdfium/use-system-libcxx-hardening.patch b/pkgs/by-name/pd/pdfium/use-system-libcxx-hardening.patch
new file mode 100644
index 000000000000..a1b8651a521e
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/use-system-libcxx-hardening.patch
@@ -0,0 +1,9 @@
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -2033,5 +2033,5 @@ config("compiler") {
+   if (use_safe_libcxx) {
+     defines += [ "_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE" ]
+-  } else {
++  } else if (use_custom_libcxx) {
+     defines += [ "_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_NONE" ]
+   }
