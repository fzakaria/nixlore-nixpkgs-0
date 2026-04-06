From: "zane-weissman" <zane-weissman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libtinfo5: init at 5.9; libtinfo6: init at 6.6
Date: Mon, 06 Apr 2026 19:56:11 +0000
Message-ID: <507359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507359
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating two packages explicitly naming versions of `libtinfo`. These are further workarounds for #89769, based on the initial workaround in #285347 -- basically just slightly modified rebuilds of `ncurses5` and `ncurses6`. This allows a workaround for the specific variant of #89769 where a program inside of an FHS environment explicitly requires `libtinfo.so.5`. I also included `libtinfo6` for symmetry with ncurses6 and future legacy compatibility.

I don't really like that the numbering is hardcoded, but I don't understand how nixpkgs automatically creates the packages `ncurses5` and `ncurses6`. If anyone wants to lend me a hand with that, it would be nice to have the versions automatically track ncurses versions for future-proofing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/507359
base-commit: d7f1a3a7b8d77f34979ba540315db3fc3493e084
