From: "tylercritchlow" <tylercritchlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ludusavi: Darwin build fails due to unconditional wayland in postFixup libPath
Date: Mon, 18 May 2026 02:07:14 +0000
Message-ID: <521419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521419
X-GitHub-Login: tylercritchlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`ludusavi` advertises `darwin` support in `meta.platforms`, but fails to evaluate on `aarch64-darwin` (and likely `x86_64-darwin`).

### Steps to reproduce
```bash
nix build 'nixpkgs#legacyPackages.aarch64-darwin.ludusavi'
```
### Expected behaviour

ludusavi should build successfully on darwin, or meta.platforms should be updated to exclude darwin if darwin support is not intended.

### Screenshots

_No response_

### Relevant log output
```console
$ nix build 'nixpkgs#legacyPackages.aarch64-darwin.ludusavi'
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'ludusavi-0.30.0'
         whose name attribute is located at /nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'postFixup' of derivation 'ludusavi-0.30.0'
         at /nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source/pkgs/by-name/lu/ludusavi/package.nix:89:3:
           88|
           89|   postFixup =
             |   ^
           90|     let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'wayland-1.24.0' in /nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source/pkgs/development/libraries/wayland/default.nix:99 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "i686-cygwin"
           "x86_64-cygwin"
           "x86_64-darwin"
           "aarch64-darwin"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
           "x86_64-solaris"
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "aarch64-netbsd"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "i686-netbsd"
           "m68k-netbsd"
           "mipsel-netbsd"
           "powerpc-netbsd"
           "riscv32-netbsd"
           "riscv64-netbsd"
           "x86_64-netbsd"
           "i686-openbsd"
           "x86_64-openbsd"
           "x86_64-redox"
         ]
         package.meta.badPlatforms = [
           "x86_64-darwin"
           "aarch64-darwin"
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@pasqui23 @megheaiulian
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521419
