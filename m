From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rp-pppoe: `meata.homepage` 404s
Date: Sun, 15 Mar 2026 18:53:10 +0000
Message-ID: <500177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500177
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If you try to visit `rp-pppoe.meta.homepage`, then you will get a 404 error.

### Steps to reproduce

1. Create a file named `test-rp-pppoe-homepage.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "013ba71c83353bfa062df4324f82a4a861ec74ac";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0prdy3jgsnpn211500nlf0n0038dh2x4ln965753gxmd7s94aivc";
      };
      pkgs = import nixpkgsDirectory { };
    in
    builtins.fetchurl pkgs.rp-pppoe.meta.homepage
    ```
1. Attempt to evaluate that Nix expression by running the following command:

    ```bash
    nix-instantiate --eval <path to test-rp-pppoe-homepage.nix>
    ```
### Expected behaviour

Visiting `rp-pppoe.meta.homepage` should not result in an error.

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'fetchurl' builtin
         at /home/jayman/Documents/Home/local/tmp/test-rp-pppoe-homepage.nix:11:1:
           10| in
           11| builtins.fetchurl pkgs.rp-pppoe.meta.homepage
             | ^
           12|

       error: unable to download 'https://github.com/dfskoll/rp-pppoe': HTTP error 404
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.7608.e9f278faa1d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/0hnnmwsmjyp8maffw4kvg4v9msyyxqvk-nixos-25.11/nixos`

### Notify maintainers

@DictXiong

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500177
