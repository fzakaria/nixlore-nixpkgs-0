From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geogebra: 5-0-785-0 -> 5-4-938-0
Date: Mon, 07 Dec 2026 23:33:24 +0000
Message-ID: <599002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599002
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description

Update `geogebra` from 5-0-785-0 to 5-4-938-0.

Upstream's 5.0 desktop branch stopped receiving builds in September 2023; the maintained line is now 5.4. The archive layout is unchanged — a `geogebra/` directory with the same `geogebra` launcher, which still honours `GG_PATH` and `JAVACMD` — so the packaging needed no changes beyond the version, the download directory, and the macOS asset name (the 5.4 line dropped the `-x64` suffix).

I refreshed the `web.archive.org` fallbacks instead of dropping them: `download.geogebra.org` keeps only the last four builds, so 5-4-938-0 will roll off the origin within a month. Both new snapshots were verified to return the complete files (80,825,222 and 96,812,469 bytes).

Download directory: https://download.geogebra.org/installers/5.4/

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nix-build -A geogebra` succeeds and the installed launcher answers `--help`. I couldn't launch the GUI (no display in my environment); `--v` exits 10 for the same reason. The bundled bytecode targets Java 17 and the package runs on the JRE 21 from nixpkgs, so there is no class-version mismatch.

The aarch64-darwin build was not tested — I have no macOS machine. The darwin hash was fetched from the published asset, but that's all.

/cc @sikmir @soupglasses

Assisted-by: opencode (DeepSeek V4.1 Flash Free)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599002
base-commit: b9b60354010081ca588be7494792f3c598c266f4
