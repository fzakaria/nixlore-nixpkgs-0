From: "Ltrlg" <Ltrlg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dioxus-cli: No longer possible to provide custom `wasm-bindgen-cli` via `$PATH`
Date: Tue, 20 Jan 2026 16:17:31 +0000
Message-ID: <481996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481996
X-GitHub-Login: Ltrlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

#478568 introduced a dependency on a specific version of `wasm-bindgen-cli` without leaving a way to provide another one. While `dioxus-cli` itself can work with several versions of `wasm-bindgen-cli`, the later expects to exactly match the version of `wasm-bindgen` in `Cargo.lock`.

### Steps to reproduce

Build a Dioxus project whose `wasm-bindgen` dependency (e.g. 0.2.108) does not match the version of `wasm-bindgen-cli` used by `dioxus-cli` (0.2.106 when discovered), with the correct `wasm-bindgen-cli` available in `$PATH`.

### Expected behaviour

The build succeeds.

### Screenshots

_No response_

### Relevant log output

```console
       > :: Bundling
       >    0.34s  INFO Bundling project...
       > warning: Waiting for cargo-metadata...
       > warning: (Try 1) Taking a while...
       > 
       > ERROR dx bundle: Incorrect wasm-bindgen-cli version: project requires version 0.2.108 but version 0.2.106 is installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 25.11 (Xantusia), 25.11.20260117.72ac591`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j0svprv1655d13l3vbd3bnimq7wzk0s4-source`

### Notify maintainers

@CathalMullan @ap-1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481996
