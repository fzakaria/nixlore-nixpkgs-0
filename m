From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clipcat
Date: Thu, 22 Oct 2026 12:24:44 +0000
Message-ID: <577346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577346
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Check out current `master` (tested at f3af85907833) or `nixpkgs-unstable`, where rustc is 1.99.0.
2. Run `nix-build -A clipcat`.
3. The build of the `clipcat-base` crate fails.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350183778

### Relevant log output
```console
       >    Compiling clipcat-base v0.26.0 (/build/source/crates/base)
       > warning: lint `repr_transparent_non_zst_fields` has been removed: converted into hard error, see <https://github.com/rust-lang/rust/issues/78586> for more information
       >   |
       >   = note: requested on the command line with `-D repr_transparent_non_zst_fields`
       >   = note: `#[warn(renamed_and_removed_lints)]` on by default
       >
       > error: lint `no_mangle_generic_items` has been removed: converted into hard error, generic items must always be mangled
       >   |
       >   = note: requested on the command line with `-D no_mangle_generic_items`
       >   = note: requested on the command line with `-D renamed-and-removed-lints`
       >
       > warning[E0602]: unknown lint: `elided_lifetimes_in_associated_constant`
       >   |
       >   = note: requested on the command line with `-D elided_lifetimes_in_associated_constant`
       >   = note: requested on the command line with `-W unknown-lints`
       >
       > For more information about this error, try `rustc --explain E0602`.
       > warning: `clipcat-base` (lib) generated 2 warnings
       > error: could not compile `clipcat-base` (lib) due to 1 previous error; 2 warnings emitted
```
### Additional context

rustc 1.99 removed the `no_mangle_generic_items` and `repr_transparent_non_zst_fields` lints (they are now hard errors). clipcat 0.26.0 lists them in `[workspace.lints.rust]` together with `renamed_and_removed_lints = "deny"`, so the build fails.

Upstream already dropped these lints after the 0.26.0 release, in xrelkd/clipcat@9761d95bfa267cb1c5b28ac27c4b63572b915f04 and xrelkd/clipcat@424fcef2d4e98a256d2897a2e901a9f7d28f0fd6, but no release contains them yet. A fix that applies these commits is in a follow-up PR.

AI disclosure: the investigation and the draft of this report were done with Claude Code (claude-opus-5-5). I reviewed the content and reproduced the failure locally.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.10-zen1, NixOS, 26.11 (Zokor), 26.11.20261020.5adc508`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- nixpkgs: `/nix/store/czb28i7a1wgf8bhd94yrv6ljlmqv8c03-source`

### Notify maintainers

@xrelkd @bot-wxt1221

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577346
