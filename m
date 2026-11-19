From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] excalifont: install complete desktop font
Date: Thu, 19 Nov 2026 14:17:37 +0000
Message-ID: <590477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590477
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`excalifont` currently packages the seven `cn-font-split` web subsets from the Excalidraw app repository. These files have identical family/style metadata and are intended to be combined through CSS `unicode-range`. Desktop consumers do not receive that CSS metadata: Typst, for example, selects one same-variant face and can silently fall back to Libertinus Serif when the selected subset lacks the required glyphs.

This PR packages the [complete WOFF2 from a revision-pinned asset in `excalidraw/cli`](https://github.com/excalidraw/cli/blob/d1e716f1aef2c2417772366b3869bbaee7b385c6/.github/assets/banner/Excalifont.woff2). The asset is byte-identical (SHA-256 `ee41ec4c06bfa0728665499de6f4b4019e7953119ab20b5aeb5917f1609c3b2a`) to the download linked from [Excalidraw's official Excalifont page](https://plus.excalidraw.com/excalifont). The derivation decompresses it and installs one complete desktop TTF plus the original WOFF2. The package version is unchanged.

The subset definitions are visible in [Excalidraw's `Excalifont/index.ts`](https://github.com/excalidraw/excalidraw/blob/v0.18.1/packages/excalidraw/fonts/Excalifont/index.ts).

Verification included a Typst document containing Latin, Greek, and Cyrillic text. Before this change, `pdffonts` showed only Libertinus Serif; with this change, it shows `Excalifont-Regular` and no Libertinus Serif fallback.

Automation disclosure: Hermes Agent (Kimi k3.1-pro) assisted with the change and this summary. The builds and checks described here were actually executed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (Font package; no binaries.)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (`x86_64-linux`: `excalifont` built successfully.)
  - [ ] [Package tests] at `passthru.tests`. (None defined.)
  - [ ] [NixOS tests] in [nixos/tests]. (Not applicable.)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (Not applicable.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Additional checks executed: `nix build .#excalifont`, `nixpkgs-review pr 590477 --checkout commit`, `nix run .#nixfmt -- --check pkgs/by-name/ex/excalifont/package.nix`, `git diff --check`, and the Typst/`pdffonts` regression probe described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590477
base-commit: 8349ccb1f49220b86f745b33f7504ef8bcb860b3
