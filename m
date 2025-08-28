From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hurl
Date: Thu, 28 Aug 2025 07:57:26 +0000
Message-ID: <437827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437827
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build `hurl` against current `master` (`f7570e0dc7cbf28c45a71011d332598c8524f94a` at the moment of writing)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305793770

### Relevant log output
```console
error: function pointer comparisons do not produce meaningful results since their addresses are not guaranteed to be unique
   --> packages/hurl/src/runner/runner_options.rs:558:5
    |
495 | #[derive(Clone, Debug, PartialEq, Eq)]
    |                        --------- in this derive macro expansion
...
558 |     pub(crate) post_entry: Option<fn() -> bool>,
    |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: the address of the same function can vary between different codegen units
    = note: furthermore, different functions could have the same address after being merged together
    = note: for more information visit <https://doc.rust-lang.org/nightly/core/ptr/fn.fn_addr_eq.html>
    = note: `-D unpredictable-function-pointer-comparisons` implied by `-D warnings`
    = help: to override `-D warnings` add `#[allow(unpredictable_function_pointer_comparisons)]`

error: function pointer comparisons do not produce meaningful results since their addresses are not guaranteed to be unique
   --> packages/hurl/src/runner/runner_options.rs:560:5
    |
495 | #[derive(Clone, Debug, PartialEq, Eq)]
    |                        --------- in this derive macro expansion
...
560 |     pub(crate) pre_entry: Option<fn(&Entry) -> bool>,
    |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: the address of the same function can vary between different codegen units
    = note: furthermore, different functions could have the same address after being merged together
    = note: for more information visit <https://doc.rust-lang.org/nightly/core/ptr/fn.fn_addr_eq.html>

error: could not compile `hurl` (lib) due to 2 previous errors
```
### Additional context

There is an already approved PR on updating `hurl` which may be a fix #436071

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@eonpatapon
@figsoda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437827
