From: "noegodinho" <noegodinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Linux Kernel 6.16
Date: Thu, 31 Jul 2025 16:14:23 +0000
Message-ID: <429888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429888
X-GitHub-Login: noegodinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

configuration.nix
`boot.kernelPackages = pkgs.linuxPackages_latest;`

Then run:
`sudo nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6fr8dalasgpy0bpykhjq2b9q65lb4j8y-linux-6.16.tar.xz
source root is linux-6.16
setting SOURCE_DATE_EPOCH to timestamp 1753651598 of file "linux-6.16/virt/lib/irqbypass.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in scripts/kernel-doc scripts/split-man.pl
scripts/split-man.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/khvhcas9y0i8vl21r76carg1f3fka6q3-perl-5.40.0/bin/perl"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/sf8zr9vfbmx6vh22rx707qdr9x18cd9r-linux-manual-6.16
checking for references to /build/ in /nix/store/sf8zr9vfbmx6vh22rx707qdr9x18cd9r-linux-manual-6.16...
gzipping man pages under /nix/store/sf8zr9vfbmx6vh22rx707qdr9x18cd9r-linux-manual-6.16/share/man/
patching script interpreter paths in /nix/store/sf8zr9vfbmx6vh22rx707qdr9x18cd9r-linux-manual-6.16
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
No manual entry for kmalloc in section 9
```

### Additional context

When tried to build the latest kernel version (6.16), I obtained the error `kernel-doc: line 1: scripts/kernel-doc: cannot execute: required file not found` and failed to build.

To be able to install the latest version, I did the following workaround:
```
nixpkgs.overlays = [
  (final: prev: {
    linux-manual = prev.linux-manual.overrideAttrs (old: {
      installCheckPhase = ''
        echo "Skipping kmalloc(9) check for kernel 6.16"
      '';
    });
  })
];
```

However, now I do not have access to kernel man pages, such as kmalloc.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/429888
