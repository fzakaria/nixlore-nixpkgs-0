From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.trivial.isFunction: Return `false` when taking a nested functor
Date: Thu, 15 Oct 2026 19:20:08 +0000
Message-ID: <574571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574571
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

While canonicalising the Nixpkgs Library functions' type signatures, I noticed that `lib.isFunction` is tighter than its name and documentation suggests after PR #520296

- #520296

Its documentation states:

```markdown
Check whether something is a function or something
annotated with function args.
```

However, its implementation could return `false` even when taking a `{ __functor = ...; }` set, given
1. The expression `input.__functor` attribute is not a built-in function.
2. The expression `input.__functor input` is not a built-in function.

Even though `__functor` value is a built-in function in most cases (since that `self` is rarely referenced), but `__functor { }` is likely still a set instead of a built-in function.
A typical example is the current implementation of `lib.setFunctionArgs`, which assign `self: f` to `output.__functor`, where `f` is the input function, making its output disqualified by `lib.isFunction`.

While we can fix the `setFunctionArgs` implementation to fit the current `lib.isFunction` implementation with additional performance enhancement, the surprising `lib.isFunction` behaviour has probably resulted in latent bugs in some other in-tree or out-of-tree Nix expressions.

Similar regression happened to `lib.functionArgs`, which was changed in similar ways in the same PR.

### Steps to reproduce

```nix-repl
nix-repl> lib = import ./lib

nix-repl> lib.isFunction (x: x)
true

nix-repl> lib.isFunction { __functor = self: x: x; }
true

nix-repl> lib.isFunction { __functor = self: { __functor = self: x: x; }; }
false

nix-repl> lib.isFunction { __functor = { __functor = self1: self2: x: x; }; }
false
```

### Minimal reproducer

```nix

```

### Expected behaviour

```nix-repl
nix-repl> lib = import ./lib

nix-repl> lib.isFunction (x: x)
true

nix-repl> lib.isFunction { __functor = self: x: x; }
true

nix-repl> lib.isFunction { __functor = self: { __functor = self: x: x; }; }
true

nix-repl> lib.isFunction { __functor = { __functor = self1: self2: x: x; }; }
true
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20261006.b253099`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/rn86w1n361pzvxpapvqn058d8bws44ql-source`

### Notify maintainers

@infinisil @hsjobeki @llakala

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

#### AI usage disclosure

- This issue is found during an AI-assisted development session to canonicalise doc-comment type signatures.
- An AI-assisted tree-wide assessment regarding this issue is performed.
- The issue itself is hand-written and is trivial to reproduce.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574571
