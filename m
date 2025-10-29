From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dpkg: Setup hook cannot handle multiple sources
Date: Wed, 29 Oct 2025 01:58:55 +0000
Message-ID: <456643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456643
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

When setting `srcs` to a list of `.deb`s (as opposed to using `src` with a single `.deb`), dpkg's unpackCmdHook attempts to [`mkdir root`](https://github.com/NixOS/nixpkgs/blob/958601389d8b86eed436370e400d4f1954534076/pkgs/by-name/dp/dpkg/setup-hook.sh#L10) twice, failing on the second invocation.

### Steps to reproduce

TODO

### Expected behaviour

Either both `.deb`s should be correctly extracted to `root`, or multiple source directories should be created.

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-1.deb
unpacking source archive /nix/store/ffffffffffffffffffffffffffffffff-2.deb
mkdir: cannot create directory 'root': File exists
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@siriobalmelli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456643
