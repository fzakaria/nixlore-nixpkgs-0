From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdlib: fails to build
Date: Thu, 26 Feb 2026 10:43:15 +0000
Message-ID: <494322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494322
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi, 

`tdlib` package fails to build. The following error occurs:
```
/nix/var/nix/builds/nix-88216-3165553542/source/td/telegram/StarManager.cpp:971:39: error: functional-style cast from 'long' to 'UserId' uses deleted function
tdlib>   971 |             if (dialog_id == DialogId(UserId(G()->is_test_dc() ? 5001167034 : 8353936423))) {
tdlib>       |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

This has been addressed upstream in the following commit:
https://github.com/tdlib/td/commit/6d509061574d684117f74133056aa43df89022fc

Nixpkgs master is referencing the `tdlib` git revision merely 1 commit behind the fixed version:

https://github.com/NixOS/nixpkgs/blob/c97aa3f2ba6e1913dd794917564df0fb11a20a05/pkgs/by-name/td/tdlib/package.nix#L50C12-L50C52

Please bump the `tdlib` revision to the fixed one.

Thanks you!

### Steps to reproduce

`nix build nixpkgs#tdlib`

### Expected behaviour

The build should succeed

### Screenshots

_No response_

### Relevant log output

```console
/nix/var/nix/builds/nix-88216-3165553542/source/td/telegram/StarManager.cpp:971:39: error: functional-style cast from 'long' to 'UserId' uses deleted function
tdlib>   971 |             if (dialog_id == DialogId(UserId(G()->is_test_dc() ? 5001167034 : 8353936423))) {
tdlib>       |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.1`
 - nixpkgs: `/nix/store/wmym80h4cr3c9p0sggdb6ihb4lnrjsnz-source`


### Notify maintainers

@vyorkin @Vonfry 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494322
