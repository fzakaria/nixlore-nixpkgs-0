From: "MurtadhaInit" <MurtadhaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: age
Date: Fri, 05 Sep 2025 20:58:39 +0000
Message-ID: <440519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440519
X-GitHub-Login: MurtadhaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Installing in any way, whether temporarily with `nix-shell -p age` or adding to configuration and switching.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, unexpected '.', expecting ID or OR_KW or DOLLAR_CURLY or '"'
       at /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/pkgs/top-level/python-packages.nix:8954:35:
         8953|
         8954|   matplotlib-sixel = callPackage ..'development/python-modules/matplotlib-sixel { };
             |                                   ^
         8955|
```
### Additional context

It's also worth noting that I have Nushell as my default user shell.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

@tazjin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440519
