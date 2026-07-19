From: "ayushthoren" <ayushthoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kitty: fix libxkbcommon runtime lookup
Date: Sun, 19 Jul 2026 07:54:04 +0000
Message-ID: <543444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543444
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kitty dynamically loads `libxkbcommon` through Python's `ctypes` module when resolving key names that are not included in its built-in mappings.

It attempts to locate the library using the conventional names such as `libxkbcommon.so.0` and `libxkbcommon.so`, but this does not work on NixOS because `libxkbcommon` is stored at an isolated path in the Nix store rather than a global library search path.

As a result, using keys such as `XF86Copy` and `XF86Paste` fail:
```
Failed to load libxkbcommon.xkb_keysym_from_name with error: Failed to find libxkbcommon
```
The solution is to patch kitty's runtime lookup to use the `libxkbcommon` path provided by the derivation via `replaceVars`.

Fixes #542805

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543444
base-commit: 6f6eab5b83ec65a0adce539a9ec5c79279b5204b
