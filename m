From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gitMinimal: add rust support
Date: Thu, 24 Sep 2026 13:45:47 +0000
Message-ID: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Git project currently has Rust as an optional dependency, and is intending to make that dependency a strict requirement as some point in the unspecified-but-probably-near future.

That's a problem for Nixpkgs, because currently building Nixpkgs' Rust platform -- specifically `cargo-auditable` -- requires Git, or at least `gitMinimal`, which means requiring Rust for Git would introduce a circular depedency.

This PR resolves those circular dependencies and adds Rust as an overridable dependency for `gitMinimal` (it's already there for `git`, `gitSVN` and `gitFull`).  It does that by adding an extra build during the Rust bootstrap process: we already compile Nixpkgs' Rust platform using pre-compiled binaries, so now we use those bootstrap binaries to compile a bootstrap build of Git, and then use that bootstrap build of Git to build the exposed Rust platform, which is used (as it is now) to build the exposed Git packages.

To resolve a similar infinite recursion issue, `python3Packages.hatch-vcs` is changed to no longer run its test suite as part of the main dependency chain, and instead to run it as part of `passthru.tests`.

**Reviewing notes**: I'd like to think I'm reasonably familiar with Git and how it's packaged, but I have incredibly little experience with Rust as a language, or how it's bootstrapped and packaged for Nixpkgs.

**AI disclosure**: Some of the work here was produced by GitHub Copilot CLI with Claude Opus 5.  I've been over all the code, and edited or completely rewritten significant chunks of it, but some of the high-level approach is LLM output that I've validated (and that broadly aligns with what I'd expected the solution to be), but isn't my own output.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566516
base-commit: b03df3c73151570120dc625c305e61274bba3052
