From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Minimal: have reference to bootstrap-tools (which should not) when store path containing dot `.`
Date: Tue, 21 Oct 2025 13:20:13 +0000
Message-ID: <454199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454199
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When `store` is set to a path containing dot (e.g., `/data/gpfs01/wlin/.nix/store` ), python3-minimal will have reference to bootstrap-tools, which breaks `strictDeps` and makes bootstrap fail.

This issue did not exist in June this year. I have not tested the current stable branch.

### Steps to reproduce

To reproduce the issue on `5e2a59a5` (current nixos-unstable), following these steps:

1. `sudo mkdir -p /data/gpfs01/wlin/{nix,.nix}`, we will place nix store there.
2. run `sudo nix --store 'local?store=/data/gpfs01/wlin/nix/store&state=/data/gpfs01/wlin/nix/state&log=/data/gpfs01/wlin/nix/log' build 'github:NixOS/nixpkgs?ref=5e2a59a5#stdenv'`, it works fine.
3. run `sudo nix --store 'local?store=/data/gpfs01/wlin/.nix/store&state=/data/gpfs01/wlin/.nix/state&log=/data/gpfs01/wlin/.nix/log' build 'github:NixOS/nixpkgs?ref=5e2a59a5#stdenv'`, python3-minimal build failed:
```
error: output '/data/gpfs01/wlin/.nix/store/2a0fnhjjywbwpyxxji9r535rjx1lmcp4-python3-minimal-3.13.7' is not allowed to refer to the following paths:
/data/gpfs01/wlin/.nix/store/4wqc1b8yjpycdn12ly3vbkak1l4w1jw1-bootstrap-tools
```

### Expected behaviour

The output of python3-minimal does not have reference to bootstrap-tools and bootstrap success.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.17.3-cachyos, NixOS, 25.11 (Xantusia), 25.11`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- nixpkgs: `/nix/store/w8hgirarw0swzjy8k6krgfpbxkf6h6ia-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/454199
