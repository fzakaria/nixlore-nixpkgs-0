From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixStatic
Date: Fri, 18 Jul 2025 15:02:32 +0000
Message-ID: <426410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426410
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Create a file named `nix-static.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      # This is the tip of the master branch at the moment.
      nixpkgsCommit = "17f6bd177404d6d43017595c5264756764444ab8";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1nwqbj0bmhdqf34d0y6qbpnwqa9bkhlqd03ffv60yami7fppnyb6";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.nixStatic
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to nix-static.nix>
    ```
### Can Hydra reproduce this build failure?

~Hydra doesn’t try to build the package.~

~EDIT: Now that [this pull request](https://github.com/NixOS/nixpkgs/pull/425387) has been merged, we’ll have to wait in order to see if Hydra is going to reproduce this build failure.~

EDIT 2: Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

<https://hydra.nixos.org/build/304563644>

### Relevant log output
```console
I tried pasting the log here, but GitHub gave me this error: “Field can not be longer than 65536 characters”.

I’ve uploaded the log here: <https://gist.github.com/Jayman2000/c4b71ada8063968c199f242e7135653e>.
```
### Additional context

~You need to use the `staging` branch in order to reproduce this bug. You can’t use the `master` branch at the moment because [this other bug](https://github.com/NixOS/nixpkgs/issues/420197) hasn’t been fixed in the `master` branch yet.~

EDIT: Now that [this pull request](https://github.com/NixOS/nixpkgs/pull/425387) has been merged, you can now reproduce this bug using the `master` branch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.805977.88983d4b665f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fw0ra797qv90xhr2033xbjlxv0520zaw-nixos-25.05/nixos`

### Notify maintainers

- @lovesegfault
- @Artturin
- @edolstra
- @Mic92
- @tomberek
- @roberth
- @Ericson2314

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426410
