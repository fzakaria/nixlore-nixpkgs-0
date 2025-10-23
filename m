From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-required-mounts: The experimental nix-command feature is required, but not enabled
Date: Thu, 23 Oct 2025 06:42:20 +0000
Message-ID: <454792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454792
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`nix-required-mounts` attempts to run [`nix show-derivation`](https://github.com/NixOS/nixpkgs/blob/47294044b7de308558bb02cbabebcf50314a5b6e/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py#L123-L130), but the `nix-command` feature is not guaranteed to be enabled. It should probably add `--extra-experimental-features nix-command` to the invocation.

### Steps to reproduce

1. Enable `nix-required-mounts` without enabling the `nix-command` feature
2. Build a package

### Expected behaviour

nix-required-mounts should work regardless of the system Nix settings

### Screenshots

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-package.drv
ERROR:root:Couldn't parse the output of`nix show-derivation`. Expected JSON, observed: b''
ERROR:root:
building '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-package.drv'...
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@SomeoneSerge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454792
