From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rhash: configure uses -msse4 -msha by default
Date: Tue, 27 Oct 2026 23:18:37 +0000
Message-ID: <579843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579843
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

By default configure script uses `OPT_SHANI=auto` which adds `-msse4 -msha` to compiler flags. This means that it will crash with SIGILL on CPUs without these instructions.


### Steps to reproduce

1. Run `nix-shell -p rhash` on CPU without SSE4 or SHA.
2. Run `echo | rhash -a -`
3. Get core dump.

### Minimal reproducer

```nix

```

### Expected behaviour

What's the current policy? If this is expected behavior then NixOS should make it clear that x86_64 CPUs should support these instructions. Otherwise it should be disabled during configure phase.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'd point out that this has more implications than it seems. rhash is used in CMake, so any packages built with it will crash during build as well.

### System metadata

This was tested inside nix-shell with nixos-26.05.12658.1f607aa79b63.
My host OS is not actually affected.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/579843
