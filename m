From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] urweb: fix build with gcc15; migrate to by-name
Date: Thu, 23 Apr 2026 08:19:33 +0000
Message-ID: <512673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512673
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- https://hydra.nixos.org/build/324350828

```
urweb.c: In function 'uw_Basis_ensqlBool':
urweb.c:3092:23: error: expected identifier or '(' before 'true'
 3092 |   static uw_Basis_int true = 1;
      |                       ^~~~
urweb.c:3093:23: error: expected identifier or '(' before 'false'
 3093 |   static uw_Basis_int false = 0;
      |                       ^~~~~
urweb.c:3096:20: error: lvalue required as unary '&' operand
 3096 |     return (char *)&false;
      |                    ^
urweb.c:3098:20: error: lvalue required as unary '&' operand
 3098 |     return (char *)&true;
      |                    ^
urweb.c: In function 'uw_Basis_stringToBool':
urweb.c:3196:24: error: expected identifier or '(' before 'true'
 3196 |   static uw_Basis_bool true = uw_Basis_True;
      |                        ^~~~
urweb.c:3197:24: error: expected identifier or '(' before 'false'
 3197 |   static uw_Basis_bool false = uw_Basis_False;
      |                        ^~~~~
urweb.c:3200:12: error: lvalue required as unary '&' operand
 3200 |     return &true;
      |            ^
urweb.c:3202:12: error: lvalue required as unary '&' operand
 3202 |     return &false;
      |            ^
```

Fetched upstream commit to fix the issue.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512673
base-commit: 3f01f1cbd20a030899517ee37ce14fa6341ed70e
