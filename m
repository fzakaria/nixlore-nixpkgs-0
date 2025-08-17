From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Open Source module doesn't forward kernelModuleMakeFlags
Date: Sun, 17 Aug 2025 10:00:18 +0000
Message-ID: <434434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434434
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm customizing the kernel to build with Clang and this required some custom settings for the nvidia open source module that could not be propagated down from the kernel settings.  Hunk for illustration:

```nix
  # Nah, build kernels from source!
  boot.kernelPackages = kernelPackages;
  hardware.nvidia.package = (config.boot.kernelPackages.nvidiaPackages.mkDriver>
    version = "580.76.05";
    sha256_64bit = "sha256-IZvmNrYJMbAhsujB4O/4hzY8cx+KlAyqh7zAVNBdl/0=";
    sha256_aarch64 = "sha256-NL2DswzVWQQMVM092NmfImqKbTk9VRgLL8xf4QEvGAQ=";
    openSha256 = "sha256-xEPJ9nskN1kISnSbfBigVaO6Mw03wyHebqQOQmUg/eQ=";
    settingsSha256 = "sha256-ll7HD7dVPHKUyp5+zvLeNqAb6hCpxfwuSyi+SAXapoQ=";
    persistencedSha256 = "sha256-bs3bUi8LgBu05uTzpn2ugcNYgR5rzWEPaTlgm0TIpHY=";
  }).overrideAttrs (old: {
    passthru = old.passthru // {
      open = old.passthru.open.override {
        kernelModuleMakeFlags = [
          "CC=${pkgs.llvmPackages.clang-unwrapped}/bin/clang"
          "KCFLAGS+=-isystem ${pkgs.glibc.dev}/include"
          "KCFLAGS+=-Wno-implicit-function-declaration"
        ];
      };
    };
  }));
```

The `KCFLAGS` must be set or clang will fail.  A wrapped clang will IIRC also fail.  Wrapped clang will definitely fail during the kernel build.  Solution seems to be limited to customizing some info bound for the `open` derivation.  `kernelModuleMakeFlags` seems like the kind of thing that would be sent to the kernel module.  It was not and the build failed.

The trouble with my expression is that the module will build but then not get installed with the rest of the kernel modules.  This was the most clean expression I could figure out.  If the nvidia module propagates its flags into the open source module or has a separate argument to do so, I can possibly make it work with just an override, which is hopefully more reliable?

[Link to source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/open.nix#L6)

More context https://discourse.nixos.org/t/supplying-custom-kernel-config/67858/17

### Steps to reproduce

- Build kernel with clang
- Give parameters to nvidia to enable it to build with the clang tools used to build the kernel


### Expected behaviour

Nvidia should forward kernelModuleMakeFlags into the open source module

### Screenshots

_No response_

### Relevant log output

```console
Nvidia module fails to load on boot and modules confirmed missing.
```

### Additional context

_No response_

### System metadata

```  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434434
