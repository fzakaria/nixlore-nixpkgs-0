From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windows11-fonts: init at 10.0.26300.9457
Date: Sun, 15 Nov 2026 14:55:15 +0000
Message-ID: <588621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588621
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fonts from Windows 11 (Segoe UI, Bahnschrift, Calibri, Microsoft YaHei, ...), extracted from Microsoft's Windows 11 Enterprise evaluation ISO like the AUR's `ttf-ms-win11-auto`. This continues Sobte's #315274, which has been idle since August 2025: their per-language font lists, with Sobte as co-author of the commit.

What's different from #315274:
- It doesn't download the whole 8.2 GB ISO. Microsoft's server supports range requests, so the fetcher pulls only the parts of `install.wim` that `7z` reads for the fonts (16 ranges, about 212 MiB) into a sparse file and runs the same extraction. The 143 fonts are byte-identical to what wimlib extracts, and wimlib checks every file against the hashes stored in the WIM.
- `update.py` traces those ranges for an ISO and rewrites `ranges.nix`, the version and the hash. It works through `maintainers/scripts/update.nix`; it needs FUSE, so it's for maintainers rather than r-ryantm. Microsoft's evaluation ISOs stay online for years (the 2022 Windows 10 one still downloads), so updates should be rare.
- The license is unfree with its own entry (`lib.licenses.mkLicense`) that links Microsoft's terms. The source is the Enterprise evaluation image; the `license.rtf` it ships carries the evaluation terms and is installed to `share/licenses`.
- Windows 10 is left out, since it reached end of life. `SansSerifCollection.ttf`, which #315274 didn't list, goes into `other`, and the build fails if a future ISO has a font that `languages.nix` doesn't list.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Assisted by Claude Code (claude-opus-5-5, claude-fable-5-2) for the range fetcher, the update script and the package; I review and test all of it before this leaves draft.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (No binaries; fontconfig picks the fonts up through `out`, e.g. Segoe UI, Microsoft YaHei and Bahnschrift.)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] `update.py` from an empty `ranges.nix` and a wrong hash restores both exactly.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588621
base-commit: d40b84f436d551a04f4b245329e2b84960c4d4cc
