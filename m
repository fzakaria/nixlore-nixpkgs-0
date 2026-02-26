From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Haven
Date: Thu, 26 Feb 2026 21:45:47 +0000
Message-ID: <494493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494493
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. nix flake update && nixos-rebuild switch

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
… while evaluating derivation 'nixos-system-nixos-26.05.20260223.2fc6539'
         whose name attribute is located at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.05.20260223.2fc6539'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."haven.service".text':

       … while evaluating definitions from `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.haven.environment':

       … while evaluating definitions from `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/nixos/modules/services/web-apps/haven.nix':

       … while evaluating the option `services.haven.settings':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: while parsing TOML: [error] toml::parse_table: newline (LF / CRLF) or EOF is expected
        --> fromTOML
            |
        100 | WOT_REFRESH_INTERVAL=24h
            |                        ^-- here
```

### Additional context

Looks like the newly updated haven module, but the upstream has a TOML syntax error?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@felixzieger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494493
