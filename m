From: "nartannt" <nartannt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lean4: System.Platform.target is not set
Date: Tue, 16 Jun 2026 15:26:24 +0000
Message-ID: <532353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532353
X-GitHub-Login: nartannt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `System.Platform.target` variable is not set in lean4. This is an issue because to cache some packages, lake relies on the value of this variable to build the url from which it downloads the relevant package releases. Since it is not set, the links are not valid and lake resorts to building the packages directly.

### Steps to reproduce

In a fresh lean project, `#eval System.Platform.target` returns an empty string.

### Expected behaviour

The variable should be set to the "llvm triple of the target platform" (according the code in the `CMakeLists.txt` file of lean4)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This variable seems to be set in the CMakeLists.txt file of the lean repository and is referenced there as `LEAN_PLATFORM_TARGET`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@Coda-Coda @jthulhu @nadja-y @xhalo32
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532353
