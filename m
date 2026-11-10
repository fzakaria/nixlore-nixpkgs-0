From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Tue, 10 Nov 2026 13:31:50 +0000
Message-ID: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/releases/1.100.0
changelog: https://github.com/rust-lang/rust/releases/tag/1.100.0
diff: https://github.com/rust-lang/rust/compare/1.99.1...1.100.0

never say never <3

tested builds:
- x86_64-linux: rustc, cargo, rustfmt, clippy, fd, ripgrep, wezterm, firefox, pkgsStatic.fd, pkgsCross.aarch64-multiplatform.fd
- aarch64-linux: rustc, cargo, rustfmt, clippy, fd, ripgrep
- aarch64-darwin: rustc, cargo, rustfmt, clippy, fd, ripgrep

see the rust update commit message for details on the patch changes to rustc.

while all rust releases tend to have some nonzero number of breaking changes, this release includes several of them which are slight-more-breaking-than-normal and came together all at once. the rust project has broadcasted these fairly well in advance, between fcws and crater run triage, but there's still some breakage (including to widely used packages like ripgrep and mdbook), so we're making the executive decision that we'll wait until *after* staging branches off to ship this one. (also, we have frankly no idea how to even find these issues besides testing a couple things and trying to compare against upstream crater runs.)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586088
base-commit: b686dab0e34563f6b0ec497ae62ef9eaf7c8d486
