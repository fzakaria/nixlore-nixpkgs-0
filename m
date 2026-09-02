From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojo-bin: init at 1.0.0
Date: Wed, 02 Sep 2026 19:18:16 +0000
Message-ID: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
In-Reply-To: <559250@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250/commits/4901f45984cc21da1b8efd906471c8c76064cca1
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Modular's official stable Mojo 1.0.0 release from fixed-output
PyPI wheels under the mojo-bin attribute, while preserving upstream's mojo
executable and wheel names. This complements the source-built, CPU-only mojo
package with the released binary toolchain and accelerator support.

Install the compiler, standard library, LLDB integration, formatter, and the
minimal MAX core and Mojo libraries needed for accelerator compilation into
one wheel-compatible prefix. Patch bundled Linux ELF objects and add the
NixOS driver-link RUNPATH so CUDA can be discovered without relying on
LD_LIBRARY_PATH; keep platform-specific patching and LLDB library naming
compatible with Apple Silicon Darwin.

Keep optional distributed transports out of scope: omit MAX SHMEM, which is
not published for aarch64-linux, and remove NIXL's UCX, libfabric, RDMA, and
ROCm transport plugins while retaining the core library required by libmax.

Mark the package unfree with native-code and bytecode provenance. Support the
official x86_64-linux, aarch64-linux, and aarch64-darwin wheels, documenting
the Linux x86-64-v3 and Neoverse N1 CPU floors. Include an updater that keeps
platform-specific wheels and synchronized Mojo/MAX dependencies pinned, plus
passthru coverage for version reporting, interpreted and compiled code, CUDA
code generation, driver RUNPATHs, no-GPU behavior, debugger/LSP tooling, and
formatting.

As an unusual one-off validation, the packaged Linux payload was exercised
on an RTX 4090 with driver 595.71.05. It detected nvidia:sm_89 and ran a
one-thread kernel with output 0 while LD_LIBRARY_PATH was unset, confirming
NixOS driver-link semantics.

Co-authored-by: Ken Lin <214774502+zinzilulo@users.noreply.github.com>
Assisted-by: Pi coding agent (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/mo/mojo-bin/package.nix  | 211 ++++++++++++++++++++++++++
 pkgs/by-name/mo/mojo-bin/sources.json |  75 +++++++++
 pkgs/by-name/mo/mojo-bin/tests.nix    | 131 ++++++++++++++++
 pkgs/by-name/mo/mojo-bin/update.sh    | 106 +++++++++++++
 4 files changed, 523 insertions(+)
 create mode 100644 pkgs/by-name/mo/mojo-bin/package.nix
 create mode 100644 pkgs/by-name/mo/mojo-bin/sources.json
 create mode 100644 pkgs/by-name/mo/mojo-bin/tests.nix
 create mode 100755 pkgs/by-name/mo/mojo-bin/update.sh

diff --git a/pkgs/by-name/mo/mojo-bin/package.nix b/pkgs/by-name/mo/mojo-bin/package.nix
new file mode 100644
index 000000000000..2369855d5fd7
--- /dev/null
+++ b/pkgs/by-name/mo/mojo-bin/package.nix
@@ -0,0 +1,211 @@
+{
+  autoAddDriverRunpath,
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  libbsd,
+  libtinfo,
+  makeWrapper,
+  patchelf,
+  python3,
+  runCommand,
+  stdenv,
+  unzip,
+}:
+
+let
+  release = builtins.fromJSON (builtins.readFile ./sources.json);
+  systemSources = release.systems.${stdenv.hostPlatform.system};
+  fetchWheel = source: fetchurl { inherit (source) url hash; };
+  pythonDependencies = with python3.pkgs; [
+    click
+    mypy-extensions
+    pathspec
+    platformdirs
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mojo-bin";
+  inherit (release) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # The full `mojo` wheel depends on the compiler, precompiled standard library,
+  # LLDB support, and mblack wheels. MAX's core runtime and Mojo libraries are
+  # also required for accelerator compilation. They must share one prefix, as
+  # with pip. max-shmem-libs is intentionally omitted: it is an optional
+  # distributed-GPU facility, is not linked by the core runtime, and upstream
+  # does not publish it for aarch64-linux.
+  srcs = map fetchWheel [
+    systemSources.mojo
+    systemSources.mojoCompiler
+    systemSources.mojoLldbLibs
+    systemSources.maxCore
+    release.common.mojoCompilerMojoLibs
+    release.common.maxMojoLibs
+    release.common.mblack
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    autoAddDriverRunpath
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libbsd
+    # Upstream LLDB links to the non-wide ncurses, panel, and terminfo ABI.
+    libtinfo
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir wheels
+    wheelNumber=0
+    for wheel in "''${srcs[@]}"; do
+      wheelNumber=$((wheelNumber + 1))
+      mkdir "wheels/$wheelNumber"
+      unzip -q "$wheel" -d "wheels/$wheelNumber"
+    done
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    sitePackages=$out/${python3.sitePackages}
+    mkdir -p "$sitePackages" $out/bin
+
+    for wheel in wheels/*; do
+      for platlib in "$wheel"/*.data/platlib; do
+        if [ -d "$platlib" ]; then
+          cp -a "$platlib"/. "$sitePackages"/
+        fi
+      done
+
+      for entry in "$wheel"/*; do
+        case "$entry" in
+          *.data) ;;
+          *) cp -a "$entry" "$sitePackages"/ ;;
+        esac
+      done
+    done
+
+    # NIXL's transport plugins implement optional distributed and multi-GPU
+    # communication and require UCX, libfabric, RDMA, or ROCm stacks. Keep the
+    # core NIXL library used by libmax, but omit those out-of-scope plugins.
+    rm -rf "$sitePackages/modular/lib/nixl"
+
+    writeEntryPoint() {
+      local program=$1
+      local module=$2
+      local function=$3
+
+      cat > "$out/bin/$program" <<EOF
+    #!${python3.interpreter}
+    import sys
+    sys.path[:0] = ["$sitePackages"] + "${python3.pkgs.makePythonPath pythonDependencies}".split(":")
+    from $module import $function
+    $function()
+    EOF
+      chmod +x "$out/bin/$program"
+    }
+
+    # Recreate the wheels' console_scripts instead of exposing the underlying
+    # native payloads directly. These entrypoints establish the SDK environment.
+    writeEntryPoint mojo mojo._entrypoints exec_mojo
+    writeEntryPoint lld mojo._entrypoints exec_lld
+    writeEntryPoint modular-crashpad-handler mojo._entrypoints exec_modular_crashpad_handler
+    writeEntryPoint gpu-query _mojo._entrypoints exec_gpu_query
+    writeEntryPoint lldb-argdumper _mojo._entrypoints exec_lldb_argdumper
+    writeEntryPoint lldb-server _mojo._entrypoints exec_lldb_server
+    writeEntryPoint llvm-symbolizer _mojo._entrypoints exec_llvm_symbolizer
+    writeEntryPoint mojo-lldb _mojo._entrypoints exec_mojo_lldb
+    writeEntryPoint mojo-lsp-server _mojo._entrypoints exec_mojo_lsp_server
+    writeEntryPoint mblack mblack patched_main
+
+    # Unlike the other console scripts, lldb-dap supplies plugin and visualizer
+    # setup. The wheel expects these two defaults in its process environment.
+    cat > $out/bin/lldb-dap <<EOF
+    #!${python3.interpreter}
+    import os
+    import sys
+    sys.path[:0] = ["$sitePackages"] + "${python3.pkgs.makePythonPath pythonDependencies}".split(":")
+    os.environ.setdefault("MODULAR_MOJO_MAX_LLDB_PLUGIN_PATH", "$sitePackages/modular/lib/libMojoLLDB.${
+      if stdenv.hostPlatform.isDarwin then "dylib" else "so"
+    }")
+    os.environ.setdefault("MODULAR_MOJO_MAX_LLDB_VISUALIZERS_PATH", "$sitePackages/modular/lib/lldb-visualizers")
+    from _mojo._entrypoints import exec_lldb_dap
+    exec_lldb_dap()
+    EOF
+    chmod +x $out/bin/lldb-dap
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for program in \
+      gpu-query \
+      lld \
+      lldb-argdumper \
+      lldb-dap \
+      lldb-server \
+      llvm-symbolizer \
+      modular-crashpad-handler \
+      mojo-lldb \
+      mojo-lsp-server
+    do
+      wrapProgram "$out/bin/$program" --prefix PATH : "$out/bin"
+    done
+
+    wrapProgram "$out/bin/mojo" \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ stdenv.cc ]}"
+  '';
+
+  passthru = {
+    tests = import ./tests.nix {
+      inherit (finalAttrs) finalPackage;
+      inherit (stdenv) shell;
+      inherit patchelf runCommand;
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Programming language and developer toolchain for heterogeneous computing";
+    longDescription = ''
+      The prebuilt Linux toolchain requires an x86-64-v3 processor on x86_64,
+      or an ARM Neoverse N1 processor or newer on aarch64. It includes the MAX
+      core runtime needed for accelerator compilation, but not MAX's optional
+      distributed multi-GPU SHMEM support.
+    '';
+    homepage = "https://www.modular.com/mojo";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      samuela
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    mainProgram = "mojo";
+  };
+})
diff --git a/pkgs/by-name/mo/mojo-bin/sources.json b/pkgs/by-name/mo/mojo-bin/sources.json
new file mode 100644
index 000000000000..939cd4608231
--- /dev/null
+++ b/pkgs/by-name/mo/mojo-bin/sources.json
@@ -0,0 +1,75 @@
+{
+  "version": "1.0.0",
+  "mblackVersion": "26.5.0",
+  "maxVersion": "26.5.0",
+  "common": {
+    "maxMojoLibs": {
+      "url": "https://files.pythonhosted.org/packages/57/ea/e942472029ecd8058a790663ddaaab3ec4f06c4438da52031dd59fdd18d4/max_mojo_libs-26.5.0-py3-none-any.whl",
+      "hash": "sha256-Vo9cFsQodq59/hkSB5UwDp1NVhgBuI1AOb0NCaQGbnQ="
+    },
+    "mojoCompilerMojoLibs": {
+      "url": "https://files.pythonhosted.org/packages/54/99/ea401ff1db56a4af8607283b95627e01b986fc67f510715b07f100118105/mojo_compiler_mojo_libs-1.0.0-py3-none-any.whl",
+      "hash": "sha256-IKkuN+y9GeLbsaUlYSqN5MnyZvVTbe9VxeKweGMg6LM="
+    },
+    "mblack": {
+      "url": "https://files.pythonhosted.org/packages/f0/36/8147d0627cde9043557f7906eabe64ff6295ec910dade5251e5703f0f6d9/mblack-26.5.0-py3-none-any.whl",
+      "hash": "sha256-ByswRkbCd5eeah0ZsIbvImu3OBgQkC6XXPHDiG0deIM="
+    }
+  },
+  "systems": {
+    "x86_64-linux": {
+      "maxCore": {
+        "url": "https://files.pythonhosted.org/packages/6b/10/c6d6e504cf5a89861691f0efd4e7f281291d90fd16ac767cd4a0ae1148bf/max_core-26.5.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-z6r/f13ZWPrC3oG7TES/sBaEKL3UtA+J5ArPalR0tEg="
+      },
+      "mojo": {
+        "url": "https://files.pythonhosted.org/packages/c4/89/326637e71282288e7d3a8ef2990dbf9fbfb07c1b3d21b836ffe2ee3111a9/mojo-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-cl1rfymlozNOPCJfNfK3Cf1GFRoKMaLCJzixk338g9k="
+      },
+      "mojoCompiler": {
+        "url": "https://files.pythonhosted.org/packages/f0/5f/f38fefe327d1c81e28def69c4a52ae4f75e389cb6e613a2c04ca8d68d582/mojo_compiler-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-6eYPljjmnKD0vnKSRoUj/JihQ/WNv5Ak9g7Wi4dKhn4="
+      },
+      "mojoLldbLibs": {
+        "url": "https://files.pythonhosted.org/packages/12/a0/8280a1869d017102d50e0dcf1962e0bc59834f8fe07b435e1a575bb5c923/mojo_lldb_libs-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-3hUch/P7TRhKhec16uBb9D+anetMuPKwfPa1nLdp2T8="
+      }
+    },
+    "aarch64-linux": {
+      "maxCore": {
+        "url": "https://files.pythonhosted.org/packages/5a/53/51e6ff16f19c9d7181e5ef338ed3ae76f13ae102c62fbe573d6866c7227f/max_core-26.5.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-JDimNC0OpwQG4kg07tkzXq48AVTUD9t+FKrm8ZCRXhY="
+      },
+      "mojo": {
+        "url": "https://files.pythonhosted.org/packages/31/e3/d429fb53aa018e592dc378def8a92c67d0978078c8c30d089019195a285f/mojo-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-ptsYsoRuxId8XNQ6Lc4VVkAFINwNRFDci0cD2rVp6aI="
+      },
+      "mojoCompiler": {
+        "url": "https://files.pythonhosted.org/packages/a5/f9/cbfe2bf947d0926ad57599513d898f1e02ee0c60af1253b779ecaa810235/mojo_compiler-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-OuPrDFiolW9ULjJPc2hm3wri+fh16KJ5y+6pYexOnug="
+      },
+      "mojoLldbLibs": {
+        "url": "https://files.pythonhosted.org/packages/38/e1/a7c6c73c875f5692587beda9ca68773bae069d60b1c79d9fffd8a2840f4d/mojo_lldb_libs-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-frHyBIKfAx/ajMnuTn9GHxyj3fHI+1Cavy628Cyd5PU="
+      }
+    },
+    "aarch64-darwin": {
+      "maxCore": {
+        "url": "https://files.pythonhosted.org/packages/bc/dd/cc7598a6fe1c8ac924f65c4346619a06fe883a7052df69b752b414208ce2/max_core-26.5.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-v1ucV6wBu4rbRri2O5jHV3yho6hwsmdoahqiFCMElsk="
+      },
+      "mojo": {
+        "url": "https://files.pythonhosted.org/packages/e1/f0/80f6d88e19c038b2ef251b137379663a61227d6918602d8d3f702121b7cf/mojo-1.0.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-aUE/7pbf1DxJVazlbkuw+JQBCY2vYVOKVjyCVxvJ2YQ="
+      },
+      "mojoCompiler": {
+        "url": "https://files.pythonhosted.org/packages/60/59/c11cf3129d4bc77b1604ac3a84bee51ee1a7cd8a3a8fa25c14528f4bd51e/mojo_compiler-1.0.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-UHfuJ8Dfu98TihHsEoOLDT8QFIqHTPlQQMnKIzKuJiI="
+      },
+      "mojoLldbLibs": {
+        "url": "https://files.pythonhosted.org/packages/ee/2c/b862539eb138fdbb934321f11fe13d67ceb0d8bebcc8351bc88b0ca4f8c2/mojo_lldb_libs-1.0.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-uPQXw8LGQFjBwRRnCGwuZEZKvNkdupOMZZtJ2UzHXFs="
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/mo/mojo-bin/tests.nix b/pkgs/by-name/mo/mojo-bin/tests.nix
new file mode 100644
index 000000000000..5dd89a8ad32a
--- /dev/null
+++ b/pkgs/by-name/mo/mojo-bin/tests.nix
@@ -0,0 +1,131 @@
+{
+  finalPackage,
+  patchelf,
+  runCommand,
+  shell,
+}:
+
+{
+  version = runCommand "mojo-bin-version" { } ''
+    export HOME=$TMPDIR
+    ${finalPackage}/bin/mojo --version | grep -F '${finalPackage.version}'
+    touch $out
+  '';
+
+  hello-world = runCommand "mojo-bin-hello-world" { } ''
+    export HOME=$TMPDIR
+    cat > hello.mojo <<'EOF'
+    def main():
+        print("Hello from Mojo!")
+    EOF
+
+    ${finalPackage}/bin/mojo hello.mojo > interpreted
+    grep -Fx 'Hello from Mojo!' interpreted
+
+    ${finalPackage}/bin/mojo build hello.mojo -o hello
+    ./hello > compiled
+    grep -Fx 'Hello from Mojo!' compiled
+
+    touch $out
+  '';
+
+  cuda-codegen = runCommand "mojo-bin-cuda-codegen" { } ''
+    export HOME=$TMPDIR
+    cat > cuda-kernel.mojo <<'EOF'
+    from max.gpu.host import DeviceContext
+    from std.gpu import thread_idx
+
+
+    def kernel():
+        print(thread_idx.x)
+
+
+    def main() raises:
+        with DeviceContext() as ctx:
+            ctx.enqueue_function[kernel](grid_dim=1, block_dim=1)
+    EOF
+
+    ${finalPackage}/bin/mojo build cuda-kernel.mojo \
+      --target-accelerator sm_75 \
+      --emit asm \
+      -o cuda-kernel.s
+    ptx=$(find . -maxdepth 1 -name 'cuda-kernel_*.ptx' -print -quit)
+    test -n "$ptx"
+    grep -Fx '.target sm_75' "$ptx"
+    grep -F '.visible .entry' "$ptx"
+    grep -F '%tid.x' "$ptx"
+
+    touch $out
+  '';
+
+  driver-runpath = runCommand "mojo-bin-driver-runpath" { nativeBuildInputs = [ patchelf ]; } ''
+    elfCount=0
+    find ${finalPackage} -type f -print0 > files
+    while IFS= read -r -d "" file; do
+      if rpath=$(patchelf --print-rpath "$file" 2>/dev/null); then
+        echo "$rpath" | grep -F '/run/opengl-driver/lib'
+        elfCount=$((elfCount + 1))
+      fi
+    done < files
+    test "$elfCount" -gt 0
+    touch $out
+  '';
+
+  no-gpu = runCommand "mojo-bin-no-gpu" { } ''
+    export HOME=$TMPDIR
+    if ${finalPackage}/bin/gpu-query > gpu-query-output 2>&1; then
+      echo "gpu-query unexpectedly found a GPU" >&2
+      exit 1
+    else
+      status=$?
+    fi
+    test "$status" -eq 2
+    grep -F 'No supported "gpu" device available.' gpu-query-output
+    grep -F 'GPU is not present' gpu-query-output
+    touch $out
+  '';
+
+  tooling = runCommand "mojo-bin-tooling" { } ''
+    export HOME=$TMPDIR
+    ${finalPackage}/bin/mojo-lldb --version | grep -F 'lldb version'
+    ${finalPackage}/bin/mojo-lsp-server --version
+
+    request='{"seq":1,"type":"request","command":"initialize","arguments":{"adapterID":"mojo"}}'
+    printf 'Content-Length: %d\r\n\r\n%s' "''${#request}" "$request" \
+      | ${finalPackage}/bin/lldb-dap > dap-response
+    grep -qF '"command":"initialize"' dap-response
+    grep -qF '"success":true' dap-response
+
+    touch $out
+  '';
+
+  formatter = runCommand "mojo-bin-formatter" { } ''
+    export HOME=$TMPDIR
+    cat > unformatted.mojo <<'EOF'
+    def main( ):
+      print( "formatted" )
+    EOF
+
+    cat > custom-mblack <<EOF
+    #!${shell}
+    touch "$TMPDIR/formatter-override-used"
+    EOF
+    chmod +x custom-mblack
+    MODULAR_MOJO_MAX_MBLACK_PATH=$PWD/custom-mblack \
+      ${finalPackage}/bin/mojo format unformatted.mojo
+    test -e "$TMPDIR/formatter-override-used"
+
+    ${finalPackage}/bin/mojo format unformatted.mojo
+    grep -Fx 'def main():' unformatted.mojo
+
+    mkdir pythonpath
+    cat > pythonpath/sitecustomize.py <<EOF
+    from pathlib import Path
+    Path("$TMPDIR/pythonpath-preserved").touch()
+    EOF
+    PYTHONPATH=$PWD/pythonpath ${finalPackage}/bin/mblack --version
+    test -e "$TMPDIR/pythonpath-preserved"
+
+    touch $out
+  '';
+}
diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
new file mode 100755
index 000000000000..dd298b7cf8ae
--- /dev/null
+++ b/pkgs/by-name/mo/mojo-bin/update.sh
@@ -0,0 +1,106 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+packageDir=$(dirname "$(readlink -f "$0")")
+
+pypiJson() {
+  curl --fail --silent --show-error "https://pypi.org/pypi/$1/$2/json"
+}
+
+wheel() {
+  local package=$1
+  local version=$2
+  local filename=$3
+  local metadata url digest hash
+
+  metadata=$(pypiJson "$package" "$version")
+  url=$(jq --exit-status --raw-output --arg filename "$filename" \
+    '.urls[] | select(.filename == $filename) | .url' <<<"$metadata")
+  digest=$(jq --exit-status --raw-output --arg filename "$filename" \
+    '.urls[] | select(.filename == $filename) | .digests.sha256' <<<"$metadata")
+  hash=$(nix hash convert --hash-algo sha256 --to sri "$digest")
+
+  jq --null-input --compact-output --arg url "$url" --arg hash "$hash" \
+    '{ $url, $hash }'
+}
+
+version=$(curl --fail --silent --show-error https://pypi.org/pypi/mojo/json | jq -er .info.version)
+mojoMetadata=$(pypiJson mojo "$version")
+mblackVersion=$(jq --exit-status --raw-output \
+  '.info.requires_dist[] | select(startswith("mblack==")) | sub("^mblack=="; "")' \
+  <<<"$mojoMetadata")
+
+maxCoreMetadata=$(curl --fail --silent --show-error https://pypi.org/pypi/max-core/json)
+maxVersion=$(jq --exit-status --raw-output '.info.version' <<<"$maxCoreMetadata")
+requiredMojoCompilerVersion=$(jq --exit-status --raw-output \
+  '.info.requires_dist[] | select(startswith("mojo-compiler==")) | sub("^mojo-compiler=="; "")' \
+  <<<"$maxCoreMetadata")
+if [[ $requiredMojoCompilerVersion != "$version" ]]; then
+  echo "max-core $maxVersion requires mojo-compiler $requiredMojoCompilerVersion, not $version" >&2
+  exit 1
+fi
+
+mojoCompilerMojoLibs=$(wheel mojo-compiler-mojo-libs "$version" \
+  "mojo_compiler_mojo_libs-$version-py3-none-any.whl")
+maxMojoLibs=$(wheel max-mojo-libs "$maxVersion" \
+  "max_mojo_libs-$maxVersion-py3-none-any.whl")
+mblack=$(wheel mblack "$mblackVersion" "mblack-$mblackVersion-py3-none-any.whl")
+
+for systemAndWheelTag in \
+  x86_64-linux:manylinux_2_34_x86_64 \
+  aarch64-linux:manylinux_2_34_aarch64 \
+  aarch64-darwin:macosx_13_0_arm64
+do
+  system=${systemAndWheelTag%%:*}
+  wheelTag=${systemAndWheelTag#*:}
+  maxCore=$(wheel max-core "$maxVersion" \
+    "max_core-$maxVersion-py3-none-$wheelTag.whl")
+  mojo=$(wheel mojo "$version" \
+    "mojo-$version-py3-none-$wheelTag.whl")
+  mojoCompiler=$(wheel mojo-compiler "$version" \
+    "mojo_compiler-$version-py3-none-$wheelTag.whl")
+  mojoLldbLibs=$(wheel mojo-lldb-libs "$version" \
+    "mojo_lldb_libs-$version-py3-none-$wheelTag.whl")
+  systemJson=$(jq --null-input --compact-output \
+    --argjson maxCore "$maxCore" \
+    --argjson mojo "$mojo" \
+    --argjson mojoCompiler "$mojoCompiler" \
+    --argjson mojoLldbLibs "$mojoLldbLibs" \
+    '{ $maxCore, $mojo, $mojoCompiler, $mojoLldbLibs }')
+
+  case "$system" in
+    x86_64-linux)
+      x86_64Linux=$systemJson
+      ;;
+    aarch64-linux)
+      aarch64Linux=$systemJson
+      ;;
+    aarch64-darwin)
+      aarch64Darwin=$systemJson
+      ;;
+  esac
+done
+
+jq --null-input \
+  --arg version "$version" \
+  --arg mblackVersion "$mblackVersion" \
+  --arg maxVersion "$maxVersion" \
+  --argjson maxMojoLibs "$maxMojoLibs" \
+  --argjson mojoCompilerMojoLibs "$mojoCompilerMojoLibs" \
+  --argjson mblack "$mblack" \
+  --argjson x86_64Linux "$x86_64Linux" \
+  --argjson aarch64Linux "$aarch64Linux" \
+  --argjson aarch64Darwin "$aarch64Darwin" \
+  '{
+    $version,
+    $mblackVersion,
+    $maxVersion,
+    common: { $maxMojoLibs, $mojoCompilerMojoLibs, $mblack },
+    systems: {
+      "x86_64-linux": $x86_64Linux,
+      "aarch64-linux": $aarch64Linux,
+      "aarch64-darwin": $aarch64Darwin
+    }
+  }' > "$packageDir/sources.json"
