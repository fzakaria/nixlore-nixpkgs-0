From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Thu, 19 Nov 2026 12:24:46 +0000
Message-ID: <589629.c7009026570@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7009026570
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this.  Waiting on https://github.com/NixOS/nixpkgs/pull/578136 to get traction before landing it though. See https://github.com/NixOS/nixpkgs/issues/563157

  Rough attempt
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  patchelf,
  python3,
  #callPackage,
  clr,
  #llvm,
  rocm-cmake,
  zstd,
  #callPackage,
  llvmPackages_23,
  bash,
}:

let
  python = python3.withPackages (ps: [
    ps.nanobind
    ps.numpy
    ps.pybind11
    #ps.torch
  ]);
  llvmSrc = fetchFromGitHub {
    owner = "llvm";
    repo = "llvm-project";
    rev = "941a04e69ee8fe4c7a162b2f1e215aa8df867534";
    hash = "sha256-se7P3JD7B8gs5qUz/lylLyRziHWb+0wnr4Mc2hTGydc=";
  };
  llvmTargetsFlag = [
    "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${
      {
        "x86_64" = "X86";
        "aarch64" = "AArch64";
      }
      .${stdenv.targetPlatform.parsed.cpu.name}
        or (throw "Unsupported CPU architecture: ${stdenv.targetPlatform.parsed.cpu.name}")
    }"
  ];

  # Proper packaging would rely on an updated rocm release so there's no llvm duplication 
  llvmPackages =
    (llvmPackages_23.override (_old: {
      version = "24.0.0-flydsl-custom"; # pulls in an additional patch that doesn't apply, needs work to skip 
      monorepoSrc = llvmSrc;
    })).overrideScope
      (
        final: prev: {
          libllvm = prev.libllvm.overrideAttrs (old: {
            doCheck = false;
            cmakeFlags =
              old.cmakeFlags
              ++ llvmTargetsFlag
              ++ [
                (lib.cmakeFeature "LLVM_TABLEGEN" "${final.tblgen}/bin/llvm-tblgen")
              ];
          });
          mlir = prev.mlir.overrideAttrs (old: {
            nativeBuildInputs = old.nativeBuildInputs ++ [ python3 ] ++ [ python3.pkgs.nanobind ];
            cmakeFlags = old.cmakeFlags ++ [
              (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
              (lib.cmakeFeature "MLIR_BINDINGS_PYTHON_NB_DOMAIN" "mlir")
              (lib.cmakeFeature "Python3_EXECUTABLE" "${python3}/bin/python3")
              (lib.cmakeFeature "Python_EXECUTABLE" "${python3}/bin/python3")
              (lib.cmakeFeature "nanobind_DIR" "${python3.pkgs.nanobind}/${python3.sitePackages}/nanobind/cmake")
              #(lib.cmakeFeature "LLVM_BUILD_UTILS" "ON")
              (lib.cmakeFeature "LLVM_TABLEGEN" "${final.tblgen}/bin/llvm-tblgen")
              (lib.cmakeFeature "MLIR_TABLEGEN_EXE" "${final.tblgen}/bin/mlir-tblgen")
            ];
          });
        }
      );
in
stdenv.mkDerivation (finalAttrs: {
  pname = "flydsl";
  version = "0.4.2";

  src = fetchFromGitHub {
    owner = "ROCm";
    repo = "FlyDSL";
    tag = "v${finalAttrs.version}";
    hash = "sha256-JRLrkq80tk6eHkb0KurbV+te9zByrW4RRgGfZLBXxdk=";
    fetchSubmodules = true;
  };

  patches = [
    ./0001-remove-manual-patchelf-calls.patch
    ./0002-set-cmake-flags.patch
    ./0003-force-install-rpath.patch
  ];

  __structuredAttrs = true;
  strictDeps = true;

  # custom build script
  dontConfigure = true;

  nativeBuildInputs = [
    patchelf
    python
    cmake
    ninja
    rocm-cmake
    llvmPackages.tblgen
  ];

  buildInputs = [
    clr
    #llvmFlydsl
    #llvm.mlir
    #llvm.llvm
    #llvm.tblgen
    #llvmFlydsl
    llvmPackages.llvm
    llvmPackages.mlir
    zstd
  ];

  env = {
    # lib/Runtime/ROCm/CMakeLists.txt: find_package(hip CONFIG PATHS $ENV{ROCM_PATH})
    ROCM_PATH = "${clr}";
    # Required by the hip-config.cmake shipped with ROCm (see scripts/build.sh)
    HIP_PLATFORM = "amd";
    # Keep setup.py's expectations in sync if it is ever invoked
    FLY_BUILD_DIR = "build-fly";
    #MLIR_PATH = "${llvm.mlir}";
    MLIR_PATH = "${llvmPackages.mlir}/lib/cmake/mlir";
    # Defensive: make build-time python deps importable (e.g. for nanobind.stubgen)
    #PYTHONPATH = ${python3.sitePackages};
    CMAKE_CXX_FLAGS = toString [
      "-Wno-unused-variable"
    ];
  };

  # stdenv's blanket `strip --strip-unneeded` would break libnanobind-*.so: it
  # removes dynamic symbols (e.g. nb_module_free) that the extension modules
  # resolve at load time, causing ImportError on Python 3.12+ (see setup.py).
  dontStrip = true;

  postInstall = ''
    find "$out/${python.sitePackages}" -type f -name '*.so*' ! -name 'libnanobind-*' \
      -print0 | xargs -0 -r strip --strip-unneeded
  '';

  buildPhase = ''
    patchShebangs scripts

    #substituteInPlace scripts/build.sh \
    #  --replace-fail '-DPython3_EXECUTABLE="$(which python3)"' '-DPython3_EXECUTABLE="${python}/bin/python"'

    substituteInPlace python/mlir_flydsl/CMakeLists.txt \
      --replace-fail '/bin/bash' '${bash}/bin/bash'

    #echo $MLIR_PATH
    #cat scripts/build.sh

    ./scripts/build.sh -j$NIX_BUILD_CORES
  '';

  preFixup = ''
    # FlyDSL assembles its python package in the build tree and never runs
    # `cmake --install`, so the built .so files keep CMake's automatic
    # BUILD_RPATH entries pointing at /build/source/build-fly/.... Those paths
    # don't exist after installation (the loader ignores them), but they fail
    # the reference audit. Strip them; $ORIGIN already covers sibling lookup
    # inside _mlir_libs.
    echo here
    while IFS= read -r -d "" f; do
      echo $f
      patchelf --print-rpath "$f" 2>/dev/null
    done < <(find "$out" -type f -name '*.so*' -print0)
  '';

  installPhase = ''
    runHook preInstall

    # Install the assembled package (pure Python + built _mlir runtime).
    # Same tree scripts/build.sh exposes via PYTHONPATH.
    mkdir -p "$out/${python.sitePackages}"
    cp -rL build-fly/python_packages/flydsl "$out/${python.sitePackages}/"

    # Minimal dist-info so pip/metadata tooling can see the package.
    distInfo="$out/${python.sitePackages}/${finalAttrs.pname}-${finalAttrs.version}.dist-info"
    mkdir -p "$distInfo"
    printf 'Metadata-Version: 2.1\nName: %s\nVersion: %s\n' "$pname" "$version" > "$distInfo/METADATA"
    echo flydsl > "$distInfo/top_level.txt"

    runHook postInstall
  '';

  # clr: libamdhip64 is linked into _mlir_libs (FlyJitRuntime).
  # llvmFlydsl: provides ld.lld, which the AOT compiler locates via PATH.
  # numpy/torch: imported by flydsl.compiler (torch unconditionally).
  propagatedBuildInputs = [
    python.pkgs.numpy
  ];

  #passthru.llvm = llvmFlydsl;

  doCheck = false; # kernel tests need a GPU (scripts/run_tests.sh)
  doInstallCheck = true;
  installCheckPhase = ''
    PYTHONPATH="$out/${python.sitePackages}" \
      python -c 'import flydsl; from flydsl._mlir import ir; print(flydsl.__version__)'
  '';

  meta = with lib; {
    description = "ROCm domain-specific language for layout algebra (Python + embedded MLIR runtime)";
    homepage = "https://github.com/ROCm/FlyDSL";
    license = licenses.asl20;
    teams = [ teams.rocm ];
    platforms = platforms.linux;
    broken = true;
  };
})
```
