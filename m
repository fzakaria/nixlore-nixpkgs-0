From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] creduce: fix build with gcc15; migrate to by-name
Date: Sat, 09 May 2026 04:30:53 +0000
Message-ID: <518263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518263
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- https://hydra.nixos.org/build/326787281

```
/build/source/unifdef/unifdef.c:204:1: warning: useless type name in empty declaration
  204 | static bool             constexpr;              /* constant #if expression */
      | ^~~~~~
/build/source/unifdef/unifdef.c:204:1: error: 'constexpr' in empty declaration
/build/source/unifdef/unifdef.c: In function 'eval_unary':
/build/source/unifdef/unifdef.c:1081:27: error: expected identifier or '(' before '=' token
 1081 |                 constexpr = false;
      |                           ^
/build/source/unifdef/unifdef.c:1098:27: error: expected identifier or '(' before '=' token
 1098 |                 constexpr = false;
      |                           ^
/build/source/unifdef/unifdef.c: In function 'ifeval':
/build/source/unifdef/unifdef.c:1165:19: error: expected identifier or '(' before '=' token
 1165 |         constexpr = killconsts ? false : true;
      |                   ^
/build/source/unifdef/unifdef.c:1168:27: error: expected specifier-qualifier-list before '?' token
 1168 |         return (constexpr ? LT_IF : ret == LT_ERROR ? LT_IF : ret);
      |                           ^
```

Vendored an upstream pull request to fix the issue.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518263
base-commit: e87f2714ac889e984d4fa12c4bc0e852e2621c10
