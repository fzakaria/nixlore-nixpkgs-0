From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tools: clangd wrapper fails to detect CPLUS_INCLUDE_PATH properly
Date: Fri, 05 Dec 2025 15:44:32 +0000
Message-ID: <468152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468152
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `clangd` wrapper in the `clang-tools` package tries to detect C++ include paths. However, it fails to detect C++ include paths specified via the `-cxx-isystem` flag. This causes some include paths specified in `/nix-support/libcxx-cxxflags` from `clang-wrapper` to be left undetected, and clangd will fail to find those libraries.

### Steps to reproduce

1. Install `clang-tools`
2. Write an C++ file that includes a header from the standard library, (For example, `#include<iostream>`)
3. `clangd` will report "file not found".

### Expected behaviour

`clangd` should be able to detect the path to the standard library.

### Screenshots

https://github.com/user-attachments/assets/eb81e2b9-4830-416b-a02f-944fe57412ca

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/xsdf4r7hl94n1a1kjj02ibs611jnmadn-source`

### Notify maintainers

@Patryk27 @RossComputerGuy @alyssais @Ericson2314 @dtzWill @emilazy @lovek323 @rrbutani @sternenseemann

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468152
