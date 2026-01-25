From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gamemode: programs.gamemode.enable = true doesn't build
Date: Sun, 25 Jan 2026 14:32:23 +0000
Message-ID: <483652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483652
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Doesn't build

### Steps to reproduce

```
programs.gamemode.enable = true;
```

For full config see https://github.com/RSWilli/nixos/blob/master/nixos/desktop/steam.nix#L34

### Expected behaviour

builds

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
warning: Git tree '/home/willi/nixos' is dirty
error: Cannot build '/nix/store/3pi09ggliz56wdp1z6gjvf7h8bx0l3i7-security-wrapper-gamemoded-x86_64-unknown-linux-musl.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8skfwlznbc277wny61dhahi90k6jwzdw-security-wrapper-gamemoded-x86_64-unknown-linux-musl
       Last 9 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > /nix/store/1ln9yc952ddvnv3gv3byn9aqbilg77ig-x86_64-unknown-linux-musl-gcc-15.2.0/libexec/gcc/x86_64-unknown-linux-musl/15.2.0/cc1: error while loading shared libraries: /nix/store/rx9c12rcc10273xrgb21kcpglddh1sry-mpfr-4.2.2/lib/libmpfr.so.6: file too short
       For full logs, run:
         nix log /nix/store/3pi09ggliz56wdp1z6gjvf7h8bx0l3i7-security-wrapper-gamemoded-x86_64-unknown-linux-musl.drv
error: Cannot build '/nix/store/agb456y8va7x8zlgrrk2jcwmq45ja1ax-unit-script-suid-sgid-wrappers-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ddl6qs1gk9vqgyfn15620ll7yxy4f18i-unit-script-suid-sgid-wrappers-start
error: Cannot build '/nix/store/0li2rhnqahlr2wy448smj866f190wdvj-unit-suid-sgid-wrappers.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5ppmpyvqg6ny4adgdjg7wcg060lkqk25-unit-suid-sgid-wrappers.service
error: Cannot build '/nix/store/xkd0n7zlv02pg60mwq8isgymsz8bfmhi-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2nfhw75770dgadr18isd4mwpfin4337f-system-units
error: Cannot build '/nix/store/ibw8gv8ppfipzhpscm8xajvp5pwbk979-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nh70dsrjwy7kaica4hpy4lzab5r5pm50-etc
error: Cannot build '/nix/store/j73cjbq72vgjh60i19iyw2mnn42lgs34-nixos-system-main-26.05.20260123.c5296fd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gv5nji5ldg9mdri2m2q1fl25z3mc8arj-nixos-system-main-26.05.20260123.c5296fd
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."main".config.system.build.toplevel'' returned non-zero exit status 1.


Nix log output:


Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/1ln9yc952ddvnv3gv3byn9aqbilg77ig-x86_64-unknown-linux-musl-gcc-15.2.0/libexec/gcc/x86_64-unknown-linux-musl/15.2.0/cc1: error while loading shared libraries: /nix/store/rx9c12rcc10273xrgb21kcpglddh1sry-mpfr-4.2.2/lib/libmpfr.so.6: file too short
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260108.3497aa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers

@kira-bruneau 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483652
