From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsi686Linux.uv`
Date: Wed, 27 Aug 2025 19:08:55 +0000
Message-ID: <437625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437625
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Create a file named `i686-linux-uv.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "33de6dfc313d6367b9785d163780eb22bc28c418";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "158nga40nsiwn8wfihlmpa17j0r06blv4i2ap7wmk4nmbw5gamgw";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.pkgsi686Linux.uv
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to i686-linux-uv.nix>
    ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
I tried pasting the log here, but GitHub gave me this error: “Field can not be longer than 65536 characters”.

I’ve uploaded the log here: <https://gist.github.com/Jayman2000/f9ae3ccfcca0cd0649675fed15cb3f8a>.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.808864.4e7667a90c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ni35blvk3ig9cds6d07s6xnf8d2wrjy4-nixos-25.05/nixos`

### Notify maintainers

- @bengsparks
- @GaetanLepage
- @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437625
