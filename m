From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] maculay2+dependencies: add meta.platforms
Date: Thu, 21 May 2026 17:16:38 +0000
Message-ID: <522728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522728
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
I added the `meta.platforms` attribute for Macaulay2 as well as some of its recently added dependencies, as determined by upstream documentation.  TOPCOM, CohomCalg, Mathic, and MathicGB don't mention anything about supported platforms.  Frobby and Macaulay2 both officially support Linux and Darwin builds (mileage may vary on other Unix platforms).  Although it [does appear](https://hydra.nixos.org/search?query=macaulay) that Hydra is building binaries, the Nixpkgs manual [says](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms)
> Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.

so this seems somewhat important.

Here are the sources I used:
- [CohomCalg](https://github.com/BenjaminJurke/cohomCalg/blob/master/manual.pdf)
- [Frobby](https://github.com/Macaulay2/frobby)
- [Macaulay2](https://github.com/Macaulay2/M2/wiki)
- [Mathic](https://github.com/Macaulay2/mathic)
- [MathicGB](https://github.com/Macaulay2/mathicgb)
- [Memtailor](https://github.com/Macaulay2/memtailor)
- [TOPCOM](https://www.wm.uni-bayreuth.de/de/team/rambau_joerg/TOPCOM/index.html)

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522728
base-commit: 69a1089550f8ec6dff4946164c3942d2497eb47e
