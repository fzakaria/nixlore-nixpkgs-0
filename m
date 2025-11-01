From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure when CUDA enabled: firefox
Date: Sat, 01 Nov 2025 01:14:57 +0000
Message-ID: <457406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457406
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempt to set `programs.firefox.enable = true`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

(Not available, build failure happpens with CUDA enabled, not built by official hydra)

### Relevant log output

```console
error: output '/nix/store/vs0wp5sp52706csac3bwgmi88782nj8q-firefox-144.0' is not allowed to refer to the following paths:
       /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0

       Shown below are chains that lead to the forbidden path(s).
       /nix/store/vs0wp5sp52706csac3bwgmi88782nj8q-firefox-144.0
       └───/nix/store/x58gvl5746i5v293rcig9k89vb8qg2jg-firefox-unwrapped-144.0
           ├───/nix/store/9bwh9xx4y08fw2384jkz3s3ai3fzg0np-onnxruntime-1.22.2
           │   ├───/nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
           │   │   ├───/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0
           │   │   └───/nix/store/zcpdazyj1izrgf7ajqqvjr64j8bqfhjm-setup-cuda-hook
           │   │       └───/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0
           │   ├───/nix/store/80x699lyc99dahf85iqdv6z1f0vv6vz2-cuda12.8-cuda_cudart-12.8.90
           │   │   ├───/nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
           │   │   ├───/nix/store/zcpdazyj1izrgf7ajqqvjr64j8bqfhjm-setup-cuda-hook
           │   │   └───/nix/store/zmx728hvh87zip6blayazwjl7ad5vgqh-cuda12.8-cuda_cccl-12.8.90
           │   │       └───/nix/store/zcpdazyj1izrgf7ajqqvjr64j8bqfhjm-setup-cuda-hook
           │   └───/nix/store/j55nsg143a22krndzhnr9f8ji78vlrdw-cuda12.8-nccl-2.27.6-1
           │       └───/nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
           └───/nix/store/j55nsg143a22krndzhnr9f8ji78vlrdw-cuda12.8-nccl-2.27.6-1
```

### Additional context

I assume this happens because I have CUDA support enabled, which in return makes `onnxruntime` depend on `nvcc`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251028-dev_64b9427
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/janrupf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/janrupf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/janrupf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/janrupf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/f8qdhxagl9g7k33j6qrqhs7wy7kj244v-lix-2.94.0-pre20251028-dev_64b9427/share`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@mweinelt (firefox)
@puffnfresh (onnxruntime
@ck3d (onnxruntime)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457406
