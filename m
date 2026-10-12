From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-artwork.wallpapers: render simple-blue and simple-dark-gray at 5120x2880
Date: Mon, 12 Oct 2026 21:59:58 +0000
Message-ID: <573404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573404
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default GNOME wallpapers, `simple-dark-gray` (dark style) and `simple-blue` (light style), are 1920x1080 PNGs from 2016. Cinnamon, Pantheon and mint-artwork use them too. On HiDPI screens they get upscaled and look blurry.

[NixOS/nixos-artwork](https://github.com/NixOS/nixos-artwork) is archived, so there's no upstream left to add higher-resolution versions to. Instead, this PR adds small SVG recreations (~5 KB each) next to `wallpapers.nix` and renders them to 5120x2880 at build time with `resvg`. That's native on 5K screens and still fewer pixels than GNOME's own 4096x4096 wallpapers.

- **Background gradients** are fitted to the original PNGs. Downscaled back to 1080p, the new renders match the originals to within 0.35 RMS of one 8-bit level (max 2).
- **The snowflake** is the official logomark from [NixOS/branding](https://github.com/NixOS/branding) (`nixos-logomark-white-flat-none`). It's inlined unchanged apart from scale and position, at the same size as in the originals. In `simple-blue` it's knocked out of the white disc with a drop shadow, as in the original.
- **License** changes from CC0 to CC BY 4.0 because of the logomark. Attribution is in the SVG sources.
- **Output paths** are unchanged, except the KDE `contents/images/<dimensions>.png` link, which becomes `5120x2880.png`.

## Screenshots

1:1 crops at 5K. "Before" is the old 1920x1080 PNG upscaled to 5120x2880, which is what a 5K screen shows.

`simple-dark-gray`:

https://github.com/user-attachments/assets/c96f982d-fa99-459d-84eb-589bf033539d

`simple-blue`:

https://github.com/user-attachments/assets/adac57ff-4c8c-41bb-baf9-fd87a04f670e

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

Also built the consumers: `gnome.nixos-gsettings-overrides`, `mint-artwork`, `pantheon.elementary-default-settings`, `pantheon.elementary-greeter` and `sanjuuni.tests.run-on-nixos-artwork`. The renders are reproducible (`nix-store --realise --check`).

**AI disclosure:** I prepared this with Claude Code (Claude Opus 5.5). It fitted the gradients to the original PNGs, wrote the SVG sources and the Nix change, and made the comparison images.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573404
base-commit: 276809537078837908968fc467abbe1c673f2b92
