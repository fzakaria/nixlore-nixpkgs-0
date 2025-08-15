From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Fri, 15 Aug 2025 23:01:16 +0000
Message-ID: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with `NIX_DEBUG` set to a level greater than zero (both with integer and string literals) causes different output: `RUNPATH` entries are missing from the produced binaries! This occurs:

- for both `env.NIX_DEBUG` and `NIX_DEBUG` when `__structuredAttrs` is `false` or unset
- for only `env.NIX_DEBUG` when `__structuredAttrs` is `true`

It's likely caused by something in one of our setup hooks taking an odd branch.

Building `saxpy` with

```console
NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm_89.nix nom build --impure .#cudaPackages_12.saxpy
```

where 

```console
$ cat ~/.config/nixpkgs/config-sm_89.nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}
```

the output has the following `RUNPATH`:

```console
$ patchelf --print-rpath ./result/bin/saxpy 
/run/opengl-driver/lib:/nix/store/bpgbzpzv10raqcvk55xsrhb9vbg96r6g-libcublas-12.8.4.1-lib/lib:/nix/store/31wgl4db2zq67jlw6nk1rzggb36isc44-cuda_cudart-12.8.90-lib/lib:/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib:/nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib
```

Modifying `pkgs/development/cuda-modules/packages/saxpy/package.nix` and setting `env.NIX_DEBUG = 1;` and building again, the output has this `RUNPATH`:

```console
$ patchelf --print-rpath ./result/bin/saxpy
/run/opengl-driver/lib:/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib:/nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434096
