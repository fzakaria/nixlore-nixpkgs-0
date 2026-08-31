From: "igor-makarov" <igor-makarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cpython`: Runtime closure bloat: pulls in `apple-sdk` + `clang-wrapper`
Date: Mon, 31 Aug 2026 20:12:58 +0000
Message-ID: <558527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558527
X-GitHub-Login: igor-makarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The runtime closure of Python3 (cpython) pulls in ~1.5GB of redundant deps. 

It looks like all the bloat can be traced to two deps, `apple-sdk` & `clang-wrapper`, which are referenced, but fail to be nuked. Their refs appear as bare hashes in the output, without `/nix/store`.

### Steps to reproduce

Install `python314Packages.weasyprint` package. Inspect runtime closure. Alternately check MVS for a [Python3 version](https://nixmultiverse.com/?pkg=python3&ver=3.14.7&sys=aarch64-darwin). 

Size is >1GB.

### Expected behaviour

Much smaller closure, like on Linux.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I do not have nix installed. I am inspecting build caches and sources directly.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@NixOS/darwin-core

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558527
