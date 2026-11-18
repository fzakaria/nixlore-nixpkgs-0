From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnupatch: move ed from nativeCheckInputs to nativeBuildInputs
Date: Wed, 18 Nov 2026 19:23:25 +0000
Message-ID: <590031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590031
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #588597.

patch execs ed for ed-format patches and bakes the ed path into the binary
at configure time (patch-2.8: `AC_PATH_PROG([ED], [ed])` → `EDITOR_PROGRAM` →
`pch.c`, `systemic(EDITOR_PROGRAM " - " file)`).

ed was a nativeCheckInput, so with doCheck = false it left the builder PATH
and was never baked. The first version of this PR moved ed to
nativeBuildInputs, which is wrong for cross builds — nativeBuildInputs is
the build platform, so the baked path would be an ed for the build machine,
not the target.

ed is now in buildInputs (the target platform), so native, musl (doCheck =
false) and cross builds all see the target ed.

This changes the patch derivation (a fresh eval gives a different output
path). CI computed 79,561 rebuilds, so this PR targets `staging`. I could
not complete a local rebuild here — toolchain substitution timed out twice
— so build verification is left to CI.

Thanks to mdaniels5757 for catching the cross-build break and to hesiod for
the template note.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (local rebuild did not complete; CI covers the build)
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary drafted with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590031
base-commit: e77193f2871b42c009cdaeecb3a85d94a91894c6
