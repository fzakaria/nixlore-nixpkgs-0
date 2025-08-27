From: "CUB3D" <CUB3D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Wed, 27 Aug 2025 03:04:01 +0000
Message-ID: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368
X-GitHub-Login: CUB3D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Rebuilding system with `nixos-rebuild switch` with `environment.memoryAllocator.provider = lib.mkDefault "scudo";` fails with the following:

```
building the system configuration...
error: builder for '/nix/store/1f9z73haq6avvv19glifalfnmpw3gsbx-malloc-provider-scudo.drv' failed with exit code 1;
       last 1 log lines:
       > cp: cannot stat '/nix/store/s43991isxhvknqmk53q7pqmkdrfvj1p4-compiler-rt-libc-19.1.7/lib/linux/libclang_rt.scudo-x86_64.so': No such file or directory
       For full logs, run:
         nix log /nix/store/1f9z73haq6avvv19glifalfnmpw3gsbx-malloc-provider-scudo.drv
error: 1 dependencies of derivation '/nix/store/jg0dg137q6irm52nc6wnlhc8qmkh4mfp-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g2g6pmbyng2sq5jr9wlrmi8da3a3b4di-etc-ld-nix.so.preload.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gq58pak7dl2fblpy82kap20fk9188nrh-etc.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-nixos-enter.drv-0/build": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-glibc-locales-2.40-66.drv-0/build/glibc-2.40/benchtests/libmvec": Directory not empty
error: 1 dependencies of derivation '/nix/store/52gnjd8qwqxlahf129hlfcwvq3rf4ra4-nixos-system-sparks-25.11.20250825.3b9f00d.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."sparks".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

Looking at the compiler-rt-libs in the store there's indeed no `libclang_rt.scudo-x86_64.so` but instead a `libclang_rt.scudo_standalone-x86_64.so` assuming that's just a name change it might just need updating [here](https://github.com/NixOS/nixpkgs/blob/f640c54825f4b4665d758dd03117462f4ab66bdd/nixos/modules/config/malloc.nix#L55)

### Steps to reproduce

Set:
```
environment.memoryAllocator.provider = lib.mkDefault "scudo";
environment.variables.SCUDO_OPTIONS = lib.mkDefault "ZeroContents=1";
```

Run `sudo nixos-rebuild switch`

### Expected behaviour

Rebuild doesn't try to copy files that don't exist

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

@joachifm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437368
