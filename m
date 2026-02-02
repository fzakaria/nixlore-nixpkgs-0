From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.bitsandbytes
Date: Mon, 02 Feb 2026 23:23:08 +0000
Message-ID: <486415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486415
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Inside a clone of nixpkgs: `nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A python3Packages.bitsandbytes .`

Tested at `master`@`958b194a1887a0d7ee18905a732be242f4a75580`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/sprn55fzyqv9q1zq3lshmcw86ly48dfg-python3.13-bitsandbytes-0.49.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7y50awrwl3058b6cq8sxz3b8cfjdcp8w-python3.13-bitsandbytes-0.49.1
         /nix/store/rn8k3x7qxnw98r7z7rdi6p4bw3gfirkl-python3.13-bitsandbytes-0.49.1-dist
       Last 25 log lines:
       >   error: exception specification is incompatible with that of previous
       >   function "rsqrtf" (declared at line 621 of
       >   /nix/store/w2657dnk2y6970ph0fqkyr0x7j34m7kf-cuda-native-redist-12.8/include/crt/math_functions.h)
       >
       >     extern float rsqrtf (float __x) noexcept (true); extern float __rsqrtf (float __x) noexcept (true);
       >                                     ^
       >
       >
       >
       >   6 errors detected in the compilation of "CMakeCUDACompilerId.cu".
       >
       >   # --error 0x2 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCUDACompiler.cmake:162 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:105 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/sprn55fzyqv9q1zq3lshmcw86ly48dfg-python3.13-bitsandbytes-0.49.1.drv
```

### Additional context

Related to closing #406675 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11pre892896.9da7f1cf7f8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos, nixos-24_11-24.11, nixos-unstable, nixos-wsl"`
 - nixpkgs: `/nix/store/a0rqwxsihszvhj4yjs05j1pg7xrp65l2-nixos/nixos`

### Notify maintainers

@bcdarwin @06kellyjac

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486415
