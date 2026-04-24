From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio{,-server}: 2026.01.1+403 -> 2026.04.0+526
Date: Fri, 24 Apr 2026 11:03:53 +0000
Message-ID: <513052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513052
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated rstudio to [2026.04.0+526](https://docs.posit.co/ide/news/#rstudio-2026.04.0).

Most notably, since this version uses Electron 39 (previously 38), it can be built without allowing insecure packages.

I've also fixed the issue caused by <https://github.com/NixOS/nixpkgs/pull/505334>, meaning <https://github.com/NixOS/nixpkgs/pull/512208> is not needed.

The PRs updating Quarto to 1.9.x (https://github.com/NixOS/nixpkgs/pull/480694 / https://github.com/NixOS/nixpkgs/pull/480693) would ideally land before this, since upstream rstudio is now shipping Quarto 1.9 with their packages. It seems to work fine as is, although I didn't fully exercise the Quarto-related features.

I've done my best with our vendored patches, but I must admit I am not fully confident that I've made all the necessary changes.
In particular, since I lack any darwin devices, I have not touched those or been able to test if the build still works.

This is my first PR, and I'd appreciate any feedback.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513052
base-commit: cdb8c179814573fc0e72082eff64d55bc20a7217
