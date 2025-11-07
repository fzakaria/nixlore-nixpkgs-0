From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Fri, 07 Nov 2025 09:39:12 +0000
Message-ID: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes we have to link against stubs because the actual libraries are only available at runtime (like those provided by NVIDIA's drivers). Leaving the stubs in the RUNPATH is a mistake because the loader will search them and load the stubs rather than the real libraries provided at runtime if the stubs are discovered first.

This PR introduces a hook which replaces stub entries with a reference to `/run/opengl-driver/lib`. It is written such that at most one reference to the driver link lib directory is added if stub entries are found; the hook does not attempt to deduplicate existing entries; it may introduce a duplicate driver link lib directory reference if a stub entry occurs before an existing driver link lib directory reference.

CUDA sample which links against the stub before:

```console
$ patchelf --print-rpath ./result/0_Introduction/matrixMul_nvrtc/matrixMul_nvrtc 
/nix/store/61cdmzcp5y82aapa1dg3d403rxpqi8h8-cuda12.8-cuda_nvrtc-12.8.93-lib/lib:/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib:/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib:/nix/store/60bccal8rk5zm3nsxszvfvv6754imwcl-cuda12.8-cuda_cudart-12.8.90/lib/stubs
```

and after:

```console
$ patchelf --print-rpath ./result/0_Introduction/matrixMul_nvrtc/matrixMul_nvrtc 
/nix/store/8d75zh50j3j0yv20pghnh6p67fvjf60j-cuda12.8-cuda_nvrtc-12.8.93-lib/lib:/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib:/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib:/run/opengl-driver/lib
```

This hook is automatically enabled for all redistributables with a `stubs` output and can be manually enabled or disabled by providing `buildRedist` the `includeRemoveStubsFromRunpathHook` boolean.

With these changes, I'm also able to build UCX and UCC with

```nix
{
  # We cannot disallow cuda_cudart's stubs since they are in the same output as the libs.
  disallowedReferences = lib.optionals enableCuda [
    (lib.getOutput "stubs" cudaPackages.cuda_nvml_dev)
  ];
}
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459416
base-commit: 13928b097b2c5679fe35ea13b72c44c883ce2b10
