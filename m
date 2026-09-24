From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osv-scanner: pin go.mod's go directive to nixpkgs' Go version
Date: Thu, 24 Sep 2026 20:28:09 +0000
Message-ID: <566631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566631
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Upstream's `go.mod` can require a newer Go release than what Nixpkgs
currently packages — e.g. `osv-scanner` 2.6.0 requires `go >= 1.27.0`,
while Nixpkgs currently ships Go 1.26.7. Since `GOTOOLCHAIN=local`
disables auto-downloading a newer toolchain, this fails the
`goModules` build outright rather than just building with an older Go.

Adds a `prePatch` that rewrites the `go` directive in `go.mod` to
whatever Go version Nixpkgs is actually building with
(`finalAttrs.passthru.go.version`), so this doesn't block future
version bumps. No functional change at the currently pinned version
(2.5.1) — verified it still builds and reports the correct version.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

This PR description was drafted with the assistance of Claude Sonnet 5
(claude-sonnet-5), reviewed and understood by me before submission, per
the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566631
base-commit: af281f96cee7512b4e89748c86881d8dcaeb64ea
