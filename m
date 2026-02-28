From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xla: 0-unstable-2025-01-21 -> 0-unstable-2026-02-21
Date: Sat, 28 Feb 2026 22:03:27 +0000
Message-ID: <495323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495323
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - Removed system libs (no longer available in XLA since https://github.com/openxla/xla/commit/10bd5e1ea5)
  - Added patchelf to nativeBuildInputs for hermetic Python patching
  - Added rules-python-nix-patchelf.patch for nix sandbox compatibility
  - Added #!/usr/bin/env shebang fixes in fetchAttrs.preInstall
  - Added @pypi//lit dependency removal
  - Changed target from selective targets to //xla/... (all of XLA)
  - Added --build_tag_filters=-no_oss,-gpu and --repo_env=NIX_DYNAMIC_LINKER
  - Fixed genrule_strategy to sandboxed,local

~Note that this will likely have a merge conflict with https://github.com/NixOS/nixpkgs/pull/492814. I do not have a preference as to which we merge first. FWIW https://github.com/NixOS/nixpkgs/pull/492814 is further along in the review process.~

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495323
base-commit: d72fb2f9b18860f71e26cdf1628357beecddec7e
