From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gupnp-av: pkgsCross.aarch64-multiplatform.gupnp-av fails on x86_64-linux
Date: Tue, 14 Apr 2026 20:23:58 +0000
Message-ID: <510084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510084
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Cross compilation fails: `nix build .#pkgsCross.aarch64-multiplatform.gupnp-av`

```
       > Run-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency gi-docgen
       > ERROR: Subproject gi-docgen is buildable: NO
       >
       > meson.build:110:15: ERROR: Automatic wrap-based subproject downloading is disabled
```

### Steps to reproduce

`nix build .#pkgsCross.aarch64-multiplatform.gupnp-av` on x86_64

### Expected behaviour

Package cross compiles cleanly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround: add 
```nix
  buildInputs = [ gi-docgen ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260410.54170c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/m5dr0w2wb9lca77ar3idab31szd6mix7-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/510084
