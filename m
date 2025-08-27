From: "nyankittone" <nyankittone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libclang: Nix commands seem to completely hang when copying path '/nix/store/...-clang-19.1.7-lib'
Date: Wed, 27 Aug 2025 13:32:04 +0000
Message-ID: <437522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437522
X-GitHub-Login: nyankittone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating the NixOS unstable channel for my user today, I noticed that I could no longer `nix-shell` into one of my C projects anymore. The command now hangs at `copying path '/nix/store/nh4ir1ylpnirrvp5jqddf4p072c7kf02-clang-19.1.7-lib' from 'https://cache.nixos.org'...`.

A bit later, I also tried upgrading NixOS (I am using NixOS unstable), and then had the `nixos-rebuild switch --upgrade` command I ran also hang at copying the exact same derivation. At the moment, I can't even upgrade my system at the moment.

I have not tried running any other Nix commands yet.

### Steps to reproduce

1) Create a directory containing a shell.nix file with the following contents:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.libclang
  ];
}
```
2) Ensure that <nixpkgs> is the current nixos-unstable channel
3) Try to run `nix-shell` inside the new directory
4) Watch as it hangs

### Expected behaviour

the nix-shell command doesn't hang

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I'm pretty new to NixOS, (and have only been using Nix for the past year) so I don't know too much about why this is happening or how this could be fixed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11pre846535.20075955deac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8ifwm76dxdr5g0lqw598x6hffpsqa601-nixos/nixos`

### Notify maintainers

@dtzWill  @Ericson2314  @lovek323  @alyssais  @RossComputerGuy  @rrbutani  @sternenseemann

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437522
