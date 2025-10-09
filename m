From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyrefly: broken on >4K pagesize systems
Date: Thu, 09 Oct 2025 05:34:28 +0000
Message-ID: <450180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450180
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Pyrefly fails to run on non-4K aarch64-linux systems.

### Steps to reproduce

On a non-4K system, run `nix-shell -p pyrefly --run pyrefly`.

### Expected behaviour

`pyrefly` does not crash

### Screenshots

_No response_

### Relevant log output
```console
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
memory allocation of 4 bytes failed
```
### Additional context

This has been a well-known problem that upstrem jemalloc [refuses to fix](https://github.com/jemalloc/jemalloc/issues/467). There was a [similar issue](https://github.com/NixOS/nixpkgs/pull/305996) with Yazi that was fixed by passing the nixpkgs jemalloc (which is built for 64K) as a buildInput. I will try out a similar approach when I have time and submit it as a PR if nobody else gets to it first.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.5-asahi, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`

### Notify maintainers

@cybardev
@QuiNzX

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450180
