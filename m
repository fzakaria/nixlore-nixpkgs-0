From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dioxus-cli: broken at runtime, missing wasm-bindgen-cli dependency
Date: Fri, 09 Jan 2026 23:39:27 +0000
Message-ID: <478566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478566
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)
- Unstable (26.05)

### Describe the bug

`dioxus-cli` 0.7.2 fails at runtime when trying to build wasm projects:

```
17:44:25 [dev] Build failed: Missing wasm-bindgen-cli@0.2.106
```

The package uses the `no-downloads` build feature, but doesn't provide `wasm-bindgen-cli` as a dependency.

### Steps to reproduce

```bash
nix shell nixpkgs#dioxus-cli
dx new test-project
cd test-project
dx build
```

### Expected behaviour

Project builds successfully, producing wasm output.

### Screenshots

_No response_

### Relevant log output

In `dx build`:

```console
ERROR dx build: Missing wasm-bindgen-cli@0.2.106
```

In `dx serve`:

```console
17:44:25 [dev] Build failed: Missing wasm-bindgen-cli@0.2.106
```

### Additional context

This also affects the 25.11 backport (#475125), which is doubly broken because `wasm-bindgen-cli_0_2_106` doesn't exist on that branch. The PR to add it (#475122) was blocked as a "breaking change," though adding the versioned package without updating the wasm-bindgen-cli alias would be non-breaking.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/i5b6sg1gwydnq62rp47argvyvn7889j2-source`

### Notify maintainers

@CathalMullan 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478566
