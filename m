From: "tuxflo" <tuxflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij: unable to install because of rustc dependency
Date: Thu, 23 Apr 2026 18:58:14 +0000
Message-ID: <512867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512867
X-GitHub-Login: tuxflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When trying to install/run I get an error that zellij version 0.44.1 requires rustc in version 1.92 (which seems not to be packaged yet).

### Steps to reproduce

Try to install zellij on nix packages 25.11 or unstable (both provide zellij 0.44.1)
For example:
```
nix shell nixpkgs#zellij
```

### Expected behaviour

zellij is downloaded an can be used

### Screenshots

_No response_

### Relevant log output

```console
❯ nix shell nixpkgs#zellij
error: Cannot build '/nix/store/fr52kql6waa7a75kr8i3bxdg9w9v3spq-zellij-0.44.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/slp8qg300nnl61b7g2lsqb3431fv83w7-zellij-0.44.1
       Last 20 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rjsbrwyhjmb8kn5cdvrqiahviwk71cn4-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/zellij-0.44.1-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
       > error: rustc 1.91.1 is not supported by the following packages:
       >   zellij@0.44.1 requires rustc 1.92
       >   zellij@0.44.1 requires rustc 1.92
       >   zellij@0.44.1 requires rustc 1.92
       >
       For full logs, run:
         nix log /nix/store/fr52kql6waa7a75kr8i3bxdg9w9v3spq-zellij-0.44.1.drv
```

### Additional context

This is the head of my `flake.nix`:
```
{
  description = "Modular NixOS configuration with Home Manager";

  inputs = {
# Stable channel as the base
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

# Unstable for select packages
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
# Pin home-manager to the matching stable branch
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
```

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20260421.10e7ad5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`

### Notify maintainers

@therealansh @0x4A6F @wahjava @matthiasbeyer @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512867
