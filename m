From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gimp3: fix Darwin build
Date: Sat, 25 Apr 2026 21:41:19 +0000
Message-ID: <513484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable `gimp3` on Linux and Darwin so it can evaluate and build on macOS.
- Add `libxcursor` only on Darwin to satisfy GIMP’s Darwin dependency.
- Adapt nixpkgs' Darwin test environment: upstream's macOS packaging job builds
  and installs a fixed prefix without running this suite, while nixpkgs runs
  the checks from a temporary build tree.
  - Restore the user/system Script-Fu path invariant expected by GIMP.
  - Add generated libgimp C-test plug-ins to Darwin's temporary rpath set.
- Set Darwin-only `GIMP_NO_WRAPPER=1` so GIMP preserves Nix’s relocatable runtime paths.

Fixes #411189

## Testing

- The Darwin build passed all 5 enabled checks.
- `nixpkgs-review` found 12 impacted packages; 5 built successfully and 7 pre-existing broken plugins were
skipped.
- Tested launching the generated Darwin application bundle.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Disclosure

This PR was prepared with non-trivial assistance from Cursor (GPT-5.6 Luna); the changes and test results were manually reviewed.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513484
base-commit: 0479695a6364a864d1485f191b1c66bfc4656aea
