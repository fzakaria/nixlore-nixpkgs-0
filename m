From: "veyndan" <veyndan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnubg: 1.07.001 -> 1.08.003
Date: Sun, 15 Mar 2026 22:19:17 +0000
Message-ID: <500229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500229
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cgit.git.savannah.gnu.org/cgit/gnubg.git/tree/ChangeLog

Along with just being a version bump, the current version of gnubg that's on `nixos-unstable` was failing for me with:
```
> In file included from external_l.l:24:
> external_y.y:115:14: error: two or more data types in declaration specifiers
>   115 |     gboolean bool;
>       |              ^~~~
> external_y.y:115:18: warning: declaration does not declare anything
>   115 |     gboolean bool;
>       |                  ^
> external_l.l: In function 'ext_lex':
> external_l.l:78:13: error: expected identifier before 'bool'
>    78 | <*>(yes|on|true){EOT}   {   yylval->bool = 1;
>       |             ^~~~
> external_l.l:81:13: error: expected identifier before 'bool'
>    81 | <*>(no|off|false){EOT}  {   yylval->bool = 0;
>       |             ^~~~
> make[2]: *** [Makefile:974: external_l.o] Error 1
```
Searching for issues with "two or more data types in declaration specifiers" in this repository showed that it might be because I'm using gcc15. After updating gnubg, I no longer see this issue.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500229
base-commit: 533335db4d4b1d4c3450adcaa9f02b94e64ae2ff
