From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Sun, 04 Oct 2026 17:55:04 +0000
Message-ID: <570230.patch.88044375479a@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230/commits/88044375479ac9ce30435c5444dd2ecbe8534392
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets OpenVINO run models on Intel NPUs; the NPU driver loads this
compiler to compile them.

Co-Authored-By: 0xMRTT <105598867+0xMRTT@users.noreply.github.com>
Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../openvino-intel-npu-compiler/package.nix   | 128 ++++++++++++++++++
 .../op/openvino-intel-npu-compiler/update.sh  |  30 ++++
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
 create mode 100755 pkgs/by-name/op/openvino-intel-npu-compiler/update.sh

diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
new file mode 100644
index 000000000000..a3313dfc1503
--- /dev/null
+++ b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+  gitMinimal,
+  level-zero,
+  onetbb,
+  pugixml,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openvino-intel-npu-compiler";
+  version = "2026.38-rc1";
+
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "npu_compiler";
+    tag = "npu_ud_" + lib.replaceStrings [ "." "-" ] [ "_" "_" ] finalAttrs.version;
+    fetchLFS = true;
+    fetchSubmodules = true;
+    hash = "sha256-rXUysfCLKc3VKavc3lG8BZtWLgvQVPTI/QP11Xk8F/Y=";
+  };
+
+  # Must be the revision from validation/openvino_config.json: building against
+  # the openvino package's source fails (ov::util::XmlDeserializer API changed).
+  openvinoSrc = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino";
+    rev = "d8047fb380b27a9d5827cb3f22aec7781ae5ac82";
+    fetchSubmodules = true;
+    hash = "sha256-djEof2C5T5EyKz5hy4TQdW0Q1WHZYVHYFLujox90r/I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    gitMinimal
+  ];
+
+  buildInputs = [
+    onetbb
+    pugixml
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # GCC 16 trips the project's -Werror; disable it globally.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  postUnpack = ''
+    cp -r --no-preserve=mode ${finalAttrs.openvinoSrc}/. "$sourceRoot"/openvino/
+  '';
+
+  # Stage the CiD preset where the build looks for it, and cover the missing
+  # `.git` directory (upstream aborts when `git rev-parse` fails).
+  postPatch = ''
+    cp CMakePresets.json openvino/CMakePresets.json
+    substituteInPlace cmake/compiler_commit_hash.cmake \
+      --replace-fail 'message(FATAL_ERROR "Failed to capture compiler git commit.")' \
+      'set(CURRENT_COMMIT_HASH "unknown")'
+  '';
+
+  cmakeDir = "../openvino";
+
+  preConfigure = ''
+    export NPU_PLUGIN_HOME=$PWD
+    export CONFIG=Release
+  '';
+
+  cmakeFlags = [
+    "--preset"
+    "cid-linux"
+    # The preset builds in openvino/build_Release; keep it in build/.
+    "-B"
+    "."
+    (lib.cmakeBool "ENABLE_NPU_PLUGIN_ENGINE" true)
+    (lib.cmakeBool "ENABLE_SYSTEM_TBB" true)
+    (lib.cmakeBool "ENABLE_SYSTEM_PUGIXML" true)
+    # The preset sets a ccache launcher, which the build sandbox does not have.
+    "-DCMAKE_C_COMPILER_LAUNCHER="
+    "-DCMAKE_CXX_COMPILER_LAUNCHER="
+    "-Wno-dev"
+  ];
+
+  ninjaFlags = [
+    "openvino_intel_npu_compiler"
+    "openvino_intel_npu_compiler_loader"
+    "openvino_intel_npu_vm_runtime"
+  ];
+
+  # Only CiD's libraries and headers are needed, everything else is deleted.
+  installPhase = ''
+    runHook preInstall
+    cmake --install . --component CiD --prefix $out
+    mv $out/cid/lib $out/cid/include $out/
+    rm -rf $out/cid
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # CMake links the bundled level-zero loader; use nixpkgs' instead.
+    patchelf --add-rpath ${lib.makeLibraryPath [ level-zero ]} $out/lib/*.so
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "OpenVINO Intel NPU Compiler (VPUXCompilerL0)";
+    homepage = "https://github.com/openvinotoolkit/npu_compiler";
+    # Bundles a pinned LLVM/MLIR snapshot (Apache-2.0 WITH LLVM-exception) and
+    # Apache-2.0 code (compiler, npu_elf runtime, cost model).
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        (WITH asl20 llvm-exception)
+      ];
+    maintainers = with lib.maintainers; [ ryan4yin ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/update.sh b/pkgs/by-name/op/openvino-intel-npu-compiler/update.sh
new file mode 100755
index 000000000000..7a014fbe9214
--- /dev/null
+++ b/pkgs/by-name/op/openvino-intel-npu-compiler/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils gawk git gnused jq nix-update
+
+set -euo pipefail
+
+attr=openvino-intel-npu-compiler
+
+# npu_ud_<year>_<week>[_<patch>]_rc<N>, e.g. npu_ud_2026_38_rc1 -> 2026.38-rc1.
+version=$(
+  git ls-remote --tags --refs https://github.com/openvinotoolkit/npu_compiler 'npu_ud_*' \
+    | sed -nE 's|.*refs/tags/npu_ud_([0-9]+)_([0-9]+)(_([0-9]+))?_rc([0-9]+)$|\1 \2 \4 \5|p' \
+    | sort -t " " -n -k1,1 -k2,2 -k3,3 -k4,4 \
+    | tail -n1 \
+    | awk -F '[ ]' '{ printf "%s.%s%s-rc%s\n", $1, $2, ($3 == "" ? "" : "." $3), $4 }'
+)
+
+if [[ "$version" == "$(nix-instantiate --eval --raw -A "$attr.version")" ]]; then
+  echo "$attr is up to date: $version"
+  exit 0
+fi
+
+nix-update "$attr" --version "$version"
+
+src=$(nix-build --no-out-link -A "$attr.src")
+openvinoRev=$(jq -r .openvinotoolkit "$src/validation/openvino_config.json")
+oldOpenvinoRev=$(nix-instantiate --eval --raw -A "$attr.openvinoSrc.rev")
+
+if [[ "$openvinoRev" != "$oldOpenvinoRev" ]]; then
+  update-source-version "$attr" --source-key=openvinoSrc --rev="$openvinoRev" --ignore-same-version
+fi
