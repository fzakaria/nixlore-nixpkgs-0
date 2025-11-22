From: "ajeetdsouza" <ajeetdsouza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: murex: throws warning "the existence of this path is not guaranteed"
Date: Sat, 22 Nov 2025 09:29:03 +0000
Message-ID: <463957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463957
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I've added the `murex` package to my `shell.nix` file, but when I start it up like so:
```shell
nix-shell --pure --run murex
```
It gives me this error:
```
Error in `export` (<stdin> 6,3694):
      Command: export   echo " WARNING: the existence of this path is not guaranteed."
      Error: variable 'echo  WARNING: the existence of this path is not guaranteed' does not exist
```
Seems like some variable in Murex's initialization script is being replaced by Nix's warning.

### Steps to reproduce

This is my shell.nix file:
```nix
let
  pkgs = import (builtins.fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/f7a9bed32efd78bf1fafb504e1a41228c2c0e7d2.tar.gz") {
    };
in pkgs.mkShell {
  buildInputs = [
    (pkgs.murex.overrideAttrs (old: { doCheck = false; }))
  ];
}
```
### Expected behaviour

There shouldn't be an error there

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/51nhfjfa76658ya1c1kllzzf7icd641m-nixpkgs/nixpkgs`

### Notify maintainers

@dit7ya @kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463957
