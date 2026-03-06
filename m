From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: littlegptracker.src
Date: Fri, 06 Mar 2026 13:24:09 +0000
Message-ID: <497220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497220
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Create a file named `littlegptracker-src.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "2a75bb5a0a58c4ecb5ef7cf66e8ccca4f6553f79";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1ask7qzfs7g5fkihx8drs8ivmq81jnw1nly3s509ydybrm1hz92l";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.littlegptracker.src
    ```
1. Attempt to build that Nix expression by running the following command:

    ```bash
    nix-build <path to littlegptracker-src.nix>
    ```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/littlegptracker.x86_64-linux

### Relevant log output
```console
this derivation will be built:
  /nix/store/4j84lq1a7zc5gfc6dhrjzzwqhxbnhkzl-source.drv
building '/nix/store/4j84lq1a7zc5gfc6dhrjzzwqhxbnhkzl-source.drv'...
structuredAttrs is enabled

trying https://github.com/djdiskmachine/littlegptracker/archive/refs/tags/1.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100  5.77M   0  5.77M   0      0  4.18M      0           00:01          4.16M
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/4j84lq1a7zc5gfc6dhrjzzwqhxbnhkzl-source.drv':
         specified: sha256-SidrFsqAn0JQqthEoYA9H0RdF6jeCeP2Pe+UpAbbL48=
            got:    sha256-j6r2iFJ3YJ3XOHwn/ENQmpZyIdMAdrWXd+EO3EWIBCw=
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6913.fabb8c9deee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/whilq7inyndwdakb4syfvjprdmj2bb7g-nixos-25.11/nixos`

### Notify maintainers

@fgaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497220
