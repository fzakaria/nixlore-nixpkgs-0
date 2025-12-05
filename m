From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] formats.javaProperties: fix cross-compilation
Date: Fri, 05 Dec 2025 14:29:10 +0000
Message-ID: <468123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468123
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, the format generator is using host-platform
binaries in nativeBuildInputs, causing build failures.

Example: failure when trying to cross-compile languagetool service
```
error: Cannot build '/nix/store/wxx06pmpxqvnz86cirm3nhvkrn3z6df9-languagetool.conf.drv'.
       Reason: builder failed with exit code 126.
       Output paths:
         /nix/store/zbpj46afs17zb9frigzqgabnlxv1fyj6-languagetool.conf
       Last 2 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 4: /nix/store/ml483zs7sgh8qf36ia8syb88yd6iaj4v-jq-aarch64-unknown-linux-gnu-1.8.1-bin/bin/jq: cannot execute binary file: Exec format error
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 5: /nix/store/9bji4bi01criyly5jq3khjnah899sayq-libiconv-aarch64-unknown-linux-gnu-1.18/bin/iconv: cannot execute binary file: Exec format error
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

@roberth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468123
base-commit: 2bf24df3f4f00c1602747332e293054ecf82ab5a
