From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive-bin-big: autoreconf to fix build with gcc 16
Date: Sun, 26 Jul 2026 03:35:24 +0000
Message-ID: <545828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545828
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(texlive-bin-big is not a real attribute, but the derivation does not appear to be actually exposed as an attribute at all. we're building this as a dependency of `texlivePackages.texlive-scripts`.)

autoconf 2.72 has a bug where AC_PROG_CXX would reject c++20 compilers, and attempts to switch to c++98 or c++11 instead of using the compiler's default (see https://mail.gnu.org/archive/html/autotools-announce/2026-03/msg00000.html). when using gcc 16, which defaults to c++20, this causes texlive-bin-big to be built with c++11, leading to issues with some of the included icu4c headers. this bug was fixed in autoconf 2.73, so we regenerate the autoconf declarations with the newest version of autconf (currently 2.73). once the configure scripts distributed with the source are regenerated with autoconf 2.73+, the `reautoconf` call should be removed.

example failing build logs: https://hydra.nixos.org/build/339248774/nixlog/1, which can be reproduced on the `wip-gcc-16` branch of Nixpkgs. found while working towards gcc 16: #537781.

we're not sure if this is the best way to thread this through the texlive derivations, but this seems to have the desired effect. feel free to let us know if there's a better way to do this.

## Things done

- Built on platform:
  - [x] x86_64-linux (`texlivePackages.texlive-scripts`, which depends on the `texlive-bin-big` derivation)
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545828
base-commit: ffe5c3286563406c34f2a29fe808380efdbdd545
