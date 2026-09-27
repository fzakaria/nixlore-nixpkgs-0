From: "sehHeiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] softmaker-{office,nx}: 2024.1234 -> 2026.1504
Date: Sun, 27 Sep 2026 20:17:55 +0000
Message-ID: <567623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567623
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`softmaker-office`: 2024.1234 -> 2026.1504
`softmaker-office-nx`: 1234 -> 1504

Updates both packages to the current upstream revision and moves the default from the SoftMaker Office 2024 edition to the 2026 edition.

Upstream revision list: https://www.softmaker.com/en/download/servicepacks

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.

### Test notes (x86_64-linux)

Hashes recomputed from the upstream archives with `nix-prefetch-url`.

- Both packages build.
- `ldd` reports no missing libraries for textmaker, planmaker and presentations in either package (6 binaries total).
- Each package installs its three `.desktop` files, the icon links and the mimetype definition.
- The version string in the binaries is `2026.1504` (`office`) and `Revision: 1504` (`nx`).
- textmaker from both packages starts and shows a working window. planmaker and presentations were only checked with `ldd`, they were not started.
- `officeVersion` is kept as the override for users who want to stay on the 2024 edition.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567623
base-commit: 569cbb09a49562dd10e62a3fe0a34b424e3894e9
