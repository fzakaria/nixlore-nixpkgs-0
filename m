From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] aalib: refactor, adopt, fix license
Date: Thu, 27 Aug 2026 00:59:17 +0000
Message-ID: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- convert hash to sri
- add patch comment to darwin patch
- move attributes around so the order makes more sense to me
- add homepage
- fix license
- adopt
- move all configureFlags into configureFlags

the output doesn't change in any significant way
all the binaries change due to change in the output path
```fish
$ diff --recursive result-*bin
Binary files result-before-bin/bin/aafire and result-bin/bin/aafire differ
Binary files result-before-bin/bin/aainfo and result-bin/bin/aainfo differ
Binary files result-before-bin/bin/aasavefont and result-bin/bin/aasavefont differ
Binary files result-before-bin/bin/aatest and result-bin/bin/aatest differ

$ diff --recursive result-*man

$ diff (strings result-before-bin/bin/aafire | psub) (strings result-bin/bin/aafire | psub)
31c31
< /nix/store/9318n8halvxr19xypk1klqbpq8hhakl4-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib
---
> /nix/store/cffh5r907aw22xy380084x7cgxpwch5c-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib

$ diff (strings result-before-bin/bin/aainfo | psub) (strings result-bin/bin/aainfo | psub)
27c27
< /nix/store/9318n8halvxr19xypk1klqbpq8hhakl4-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib
---
> /nix/store/cffh5r907aw22xy380084x7cgxpwch5c-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib

$ diff (strings result-before-bin/bin/aasavefont | psub) (strings result-bin/bin/aasavefont | psub
)
26c26
< /nix/store/9318n8halvxr19xypk1klqbpq8hhakl4-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib
---
> /nix/store/cffh5r907aw22xy380084x7cgxpwch5c-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib

$ diff (strings result-before-bin/bin/aatest | psub) (strings result-bin/bin/aatest | psub)
39c39
< /nix/store/9318n8halvxr19xypk1klqbpq8hhakl4-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib
---
> /nix/store/cffh5r907aw22xy380084x7cgxpwch5c-aalib-1.4rc5/lib:/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib:/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556877
base-commit: 1f950b129d2ae99ef348f6158b7abee04939dbac
