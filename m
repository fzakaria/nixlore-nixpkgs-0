From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat-full: flake8 linting broken due to nix-package processing
Date: Mon, 29 Sep 2025 23:11:08 +0000
Message-ID: <447336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447336
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running `aider` and it tries to lint some python code, I get `/nix/store/16x768g8b0f38jxkrswyxjcj8x5msf84-python3-3.12.11/bin/python3.12: Error while finding module specification for '/nix/store/vh1jngha2vm835k91vwldiimfqh8090h-python3.12-flake8-7.2.0'
(ModuleNotFoundError: No module named '/nix/store/vh1jngha2vm835k91vwldiimfqh8090h-python3')

The code that provokes this is in commit 28b2ad68933f2b579972fb450cd9336868de1f1c
Yet, also without that commit, flaking would fail (see https://github.com/Aider-AI/aider/blob/f8aa80396d9696111c93f6f34adbf10347c59a1a/aider/linter.py#L137)

Not sure what's the most elegant solution.

### Steps to reproduce

Install and run aider

### Expected behaviour

flake8 is being called reliably

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/f4989aa56frar4hhr107kg3dxmvv4g9h-source`


### Notify maintainers

@happysalada @yzx9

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447336
