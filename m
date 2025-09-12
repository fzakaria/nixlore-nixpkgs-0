From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-required-mounts: broken following updates to Nix
Date: Fri, 12 Sep 2025 14:00:52 +0000
Message-ID: <442378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442378
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nix/pull/13263, the `__json` attribute is no longer present in `env` in the serialized JSON output produced by `nix derivation show`; instead it is available in the `structuredAttrs` object. Example from Nix 2.30.2 with `pkgsForCudaArch.sm_89.cudaPackages.saxpy.passthru.gpuCheck`:
```json
{
  "/nix/store/vg0w8z7601gxigh5wq2p96h3r1i0vyaf-cuda12.8-saxpy-0-unstable-2023-07-11.drv": {
    "args": [
      "-e",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "builder": "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash",
    "env": {
      "out": "/nix/store/cyahrphrsni75ki5ql7dn61061823snw-cuda12.8-saxpy-0-unstable-2023-07-11"
    },
    "inputDrvs": {
      "/nix/store/2qydbgdgkmy3kxv7fviz3p3a65jk6vn0-cuda12.8-libcublas-12.8.4.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/6pjqjgf0l505m621mav7g4x8gcfwk8ax-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/9j8w4bcicjkza42lizkrrx7sb6jw2qik-cmake-3.31.7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/bjsb6wdjykafnkixq156qdvmxhsm2bai-bash-5.3p3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/fmsgzfm8iaf2fff1kg6mlprkc40m2j98-cuda12.8-cuda_nvcc-12.8.93.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/kz8izn2w4pzya3l1kmp72awnh8vb6q24-cuda12.8-cuda_cccl-12.8.90.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/z5092fjaky0vfb56wfrnvbs7b37qjs60-cuda12.8-cuda_cudart-12.8.90.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/mamfjqj4j7fl88908pvmgp8n25wna57z-src",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "cuda12.8-saxpy-0-unstable-2023-07-11",
    "outputs": {
      "out": {
        "path": "/nix/store/cyahrphrsni75ki5ql7dn61061823snw-cuda12.8-saxpy-0-unstable-2023-07-11"
      }
    },
    "structuredAttrs": {
      "NIX_MAIN_PROGRAM": "saxpy",
      "buildInputs": [
        "/nix/store/5f4bfjm2z00kj2jkxmin7n3fbiq63v6i-cuda12.8-cuda_cccl-12.8.90-dev",
        "/nix/store/bkh4bxkjziab7xs7jdp3mw1gif94q0rr-cuda12.8-cuda_cudart-12.8.90-dev",
        "/nix/store/a84agvw61bf6zc812rxh0svyviqvqj97-cuda12.8-libcublas-12.8.4.1-dev"
      ],
      "builder": "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash",
      "cmakeFlags": [
        "-DCMAKE_VERBOSE_MAKEFILE:BOOL=TRUE",
        "-DCMAKE_CUDA_ARCHITECTURES:STRING=89"
      ],
      "configureFlags": [],
      "depsBuildBuild": [],
      "depsBuildBuildPropagated": [],
      "depsBuildTarget": [],
      "depsBuildTargetPropagated": [],
      "depsHostHost": [],
      "depsHostHostPropagated": [],
      "depsTargetTarget": [],
      "depsTargetTargetPropagated": [],
      "doCheck": false,
      "doInstallCheck": true,
      "env": {
        "NIX_MAIN_PROGRAM": "saxpy"
      },
      "mesonFlags": [],
      "name": "cuda12.8-saxpy-0-unstable-2023-07-11",
      "nativeBuildInputs": [
        "/nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7",
        "/nix/store/vn9gj256rdafjhi0hw239qflymx464q0-cuda12.8-cuda_nvcc-12.8.93-dev"
      ],
      "outputChecks": {
        "out": {}
      },
      "outputs": [
        "out"
      ],
      "patches": [],
      "pname": "saxpy",
      "postInstallCheck": "$out/bin/saxpy\n",
      "preUnpack": "ls -la /dev/\nexit 1\n",
      "propagatedBuildInputs": [],
      "propagatedNativeBuildInputs": [],
      "requiredSystemFeatures": [
        "cuda"
      ],
      "src": "/nix/store/mamfjqj4j7fl88908pvmgp8n25wna57z-src",
      "stdenv": "/nix/store/k6cazhmqchjpr86mg93sh4n4rjm5mzbr-stdenv-linux",
      "strictDeps": true,
      "system": "x86_64-linux",
      "version": "0-unstable-2023-07-11"
    },
    "system": "x86_64-linux"
  }
}
```
The script must be updated to handle both cases given there's no explicit range of Nix versions we support:

https://github.com/NixOS/nixpkgs/blob/9a7fc1295aa8e3543e57aecab02c7fe1d2db6145/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py#L64-L68

Additionally, the script should be updated to avoid using `nix show-derivation`, a deprecated alias to `nix derivation show`, again dependent on Nix version:

https://github.com/NixOS/nixpkgs/blob/9a7fc1295aa8e3543e57aecab02c7fe1d2db6145/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py#L115-L122

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442378
