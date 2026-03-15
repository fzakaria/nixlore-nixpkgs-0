From: "elijah629" <elijah629@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Sun, 15 Mar 2026 01:41:30 +0000
Message-ID: <498893.c4061942067@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4061942067
X-GitHub-Login: elijah629
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back from my vacation:
```nix
{
  nixConfig = {
    extra-experimental-features = [ "fetch-closure" ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";

      prebuiltPackage =
        name: outputPaths:
        let
          outputNames = builtins.attrNames outputPaths;
          self = outputPaths // {
            inherit name;
            pname = name;
            type = "derivation";
            outPath = outputPaths.out;
            outputName = "out";
            outputs = outputNames;
            propagatedBuildInputs = [ ];
            nativeBuildInputs = [ ];
            passthru = { };
            meta = { };
            override = _: self;
            overrideAttrs = _: self;
            overrideDerivation = _: self;
          };
        in
        self;

      hipblasltHydraOut = builtins.fetchClosure {
        fromStore = "https://cache.nixos.org";
        fromPath = /nix/store/sp5654slsxfvyqsyyqq0rn209k9qcj84-hipblaslt-7.2.0;
        inputAddressed = true;
      };

      rocsparseHydra = prebuiltPackage "rocsparse-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/qic58vzxyc8s9pl7pmk3y0gh0l7nx3im-rocsparse-7.2.0;
          inputAddressed = true;
        };
      };

      rocsolverHydra = prebuiltPackage "rocsolver-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/2lnmnj8a273mhy7qlgbhh9x6bx3h6mfd-rocsolver-7.2.0;
          inputAddressed = true;
        };
      };

      hipsolverHydra = prebuiltPackage "hipsolver-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/nf42h9daqb9w75jqrs1crlxx1v0i6nm5-hipsolver-7.2.0;
          inputAddressed = true;
        };
      };

      hipblasHydra = prebuiltPackage "hipblas-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/sxv7cmh2j1lwym732sq5jv0dxxsh7pkz-hipblas-7.2.0;
          inputAddressed = true;
        };
      };

      hipsparseHydra = prebuiltPackage "hipsparse-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/2qsfkyv9cyig3v4hlaw94mz66lbdmz01-hipsparse-7.2.0;
          inputAddressed = true;
        };
      };

      migraphxHydra = prebuiltPackage "migraphx-7.2.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/5hzfb0xvm9fzkrbgib8x3dz0gvyvjf3i-migraphx-7.2.0;
          inputAddressed = true;
        };
      };

      magmaHipHydra = prebuiltPackage "magma-2.9.0" {
        out = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/in1n1gn5xm2n1xa21dkk6ccpldx813bk-magma-2.9.0;
          inputAddressed = true;
        };
        test = builtins.fetchClosure {
          fromStore = "https://cache.nixos.org";
          fromPath = /nix/store/z6qm2ql86xiacidzrfyvnwq3z0iy6vy8-magma-2.9.0-test;
          inputAddressed = true;
        };
      };

      rocmOverlay = final: prev: {
        rocmPackages = prev.rocmPackages.overrideScope (
          _: rprev: {
            hipblaslt = hipblasltHydraOut;
            rocsparse = rocsparseHydra;
            rocblas =
              (prebuiltPackage "rocblas-7.2.0" {
                out = builtins.fetchClosure {
                  fromStore = "https://cache.nixos.org";
                  fromPath = /nix/store/nm6r2fja4qfc020h12g8k0y0nnwy5wc0-rocblas-7.2.0;
                  inputAddressed = true;
                };
                benchmark = /nix/store/513bp1dlmq9i9a4s8nfhfq91p93n77jj-rocblas-7.2.0-benchmark;
                test = /nix/store/9sm3l7r9m2dnk2dsj4dhjjb7a6vx95i3-rocblas-7.2.0-test;
              })
              // {
                amdgpu_targets = builtins.concatStringsSep ";" (rprev.clr.localGpuTargets or rprev.clr.gpuTargets);
              };
            rocsolver = rocsolverHydra;
            hipsolver = hipsolverHydra;
            hipblas = hipblasHydra;
            hipsparse = hipsparseHydra;
            migraphx = migraphxHydra;
          }
        );

        "magma-hip" = magmaHipHydra;
        onnxruntime =
          let
            self = {
              pname = "onnxruntime";
              version = "1.23.2";
              name = "onnxruntime-1.23.2";
              type = "derivation";
              out = builtins.fetchClosure {
                fromStore = "https://cache.nixos.org";
                fromPath = /nix/store/8lyybn9v4qy7kcwi0fgqknn5xp2r2agc-onnxruntime-1.23.2;
                inputAddressed = true;
              };
              dev = builtins.fetchClosure {
                fromStore = "https://cache.nixos.org";
                fromPath = /nix/store/wlccyiq9nqd3q0ic00afskzm112yz28c-onnxruntime-1.23.2-dev;
                inputAddressed = true;
              };
              dist = builtins.fetchClosure {
                fromStore = "https://cache.nixos.org";
                fromPath = /nix/store/7lv745ihn9mpgcxp5r9s0xh337hx4pl3-onnxruntime-1.23.2-dist;
                inputAddressed = true;
              };
              outputs = [
                "out"
                "dev"
                "dist"
              ];
              outPath = self.out;
              outputName = "out";
              propagatedBuildInputs = [ ];
              nativeBuildInputs = [ ];
              protobuf = prev.protobuf;
              passthru = {
                cudaSupport = false;
                ncclSupport = false;
                cudaPackages = { };
                inherit (prev) protobuf;
              };
              meta = { };
              override = _: self;
              overrideAttrs = _: self;
              overrideDerivation = _: self;
            };
          in
          self;
      };

      pkgs = import nixpkgs {
        inherit system;
        overlays = [ rocmOverlay ];
      };

      pkgsRocm = import nixpkgs {
        inherit system;
        overlays = [ rocmOverlay ];
        config = {
          cudaSupport = false;
          rocmSupport = true;
        };
      };

      python = pkgs.python313 or pkgs.python3;
      rocmPython = pkgsRocm.python313 or pkgsRocm.python3;

      trainPython = rocmPython.withPackages (
        ps: with ps; [
          attrs
          cattrs
          coremltoolsPy
          numpy
          protobuf
          pyaml
          sympy
          tqdm
          ultralytics
          torchWithRocm
          torchvision
        ]
      );

      train = pkgs.writeShellApplication {
        name = "train";
        runtimeInputs = [ trainPython ];
        text = ''
                    export PYTHONNOUSERSITE=1
                    # shellcheck source=/dev/null
                    source "$PWD/nix/blender-env.sh"
                    hip_root="$(find /nix/store -maxdepth 1 -type d -name '*-clr-7.2.0' | head -n 1)"
                    device_libs_root="$(find /nix/store -maxdepth 1 -type d -name '*-rocm-device-libs-22.0.0-rocm' | head -n 1)"
                    hiprtc_cxx_opts=""
                    while IFS= read -r include_dir; do
                      include_dir="$(printf '%s' "$include_dir" | sed 's/^[[:space:]]*//')"
                      if [ -n "$include_dir" ]; then
                        hiprtc_cxx_opts="$hiprtc_cxx_opts -isystem $include_dir"
                      fi
                    done <<EOF
          $(c++ -xc++ -E -v /dev/null 2>&1 | sed -n '/#include <...> search starts here:/,/End of search list./p' | sed '1d;$d')
          EOF
                    export XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-/tmp/vex-id-xdg-config}"
                    export XDG_CACHE_HOME="''${XDG_CACHE_HOME:-/tmp/vex-id-xdg-cache}"
                    mkdir -p "$XDG_CONFIG_HOME/miopen" "$XDG_CACHE_HOME/miopen/kcache"
                    export HSA_OVERRIDE_GFX_VERSION="''${HSA_OVERRIDE_GFX_VERSION:-12.0.1}"
                    export PYTORCH_ROCM_ARCH="''${PYTORCH_ROCM_ARCH:-gfx1201}"
                    export GPU_TARGETS="''${GPU_TARGETS:-gfx1201}"
                    export AMDGPU_TARGETS="''${AMDGPU_TARGETS:-gfx1201}"
                    export ROCM_PATH="''${ROCM_PATH:-$hip_root}"
                    export HIP_PATH="''${HIP_PATH:-$hip_root}"
                    export HIP_DEVICE_LIB_PATH="''${HIP_DEVICE_LIB_PATH:-$device_libs_root/amdgcn/bitcode}"
                    export HIPRTC_COMPILE_OPTIONS_APPEND="''${HIPRTC_COMPILE_OPTIONS_APPEND:---gpu-architecture=gfx1201 --rocm-path=$ROCM_PATH --hip-path=$HIP_PATH --hip-device-lib-path=$HIP_DEVICE_LIB_PATH$hiprtc_cxx_opts}"
                    export MIOPEN_USER_DB_PATH="''${MIOPEN_USER_DB_PATH:-$XDG_CONFIG_HOME/miopen}"
                    export MIOPEN_CUSTOM_CACHE_DIR="''${MIOPEN_CUSTOM_CACHE_DIR:-$XDG_CACHE_HOME/miopen/kcache}"
                    exec ${trainPython}/bin/python "$PWD/scripts/train_yolo26.py" "$@"
        '';
      };
    in
    {
      packages.${system} = {
        inherit
          train
          ;
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          train
          trainPython
        ];

        PYTHONNOUSERSITE = "1";
      };

      formatter.${system} = pkgs.nixfmt-rfc-style;
    };
}
```
Training script is roughly the example Ultralytics YOLO26 training script with GPU enabled.
