From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibm-plex: don't install macOS metadata as fonts
Date: Tue, 03 Nov 2026 16:09:52 +0000
Message-ID: <582734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582734
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `plex-mono-variable` zip contains a `__MACOSX` folder. It is unpacked with `stripRoot = false`, so `installFonts` installs the AppleDouble files in it as fonts. On master, `ibm-plex.mono-variable` has:

```
share/fonts/truetype/._IBM Plex Mono Var-Italic.ttf
share/fonts/truetype/._IBM Plex Mono Var-Roman.ttf
share/fonts/woff/._IBM Plex Mono Var-Italic.woff      (webfont output)
share/fonts/woff/._IBM Plex Mono Var-Roman.woff
share/fonts/woff2/._IBM Plex Mono Var-Italic.woff2
share/fonts/woff2/._IBM Plex Mono Var-Roman.woff2
```

These end up in profiles via `ibm-plex`, and font loaders warn about them, e.g. fontdb, which resvg uses:

```
WARN  fontdb] Failed to load a font face 0 from '/etc/profiles/per-user/…/share/fonts/truetype/._IBM Plex Mono Var-Italic.ttf' cause malformed font.
```

This removes `__MACOSX` in `preInstall`, next to the existing cleanup of `unhinted` and `split`. After this change:

- no output of `ibm-plex` or of any family in its passthru contains a `._*` file;
- `mono-variable` has the same real font files as before.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---

Disclosure: Claude Code (Claude Opus 5.5) wrote this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582734
base-commit: 510ce503d5055ea25a461f95b793ee992a650d44
