From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] orioledb: init at 17.20
Date: Mon, 27 Apr 2026 09:05:11 +0000
Message-ID: <513940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to package [`orioledb`](https://www.orioledb.com/), which is an [extension](https://github.com/orioledb/orioledb) that needs a [patched version of postgresql](https://github.com/orioledb/postgres). In other words, I need to package a postgresql fork.

The first thing I tried downstream was something like `(postgresql.overrideAttrs { src = ... orioledb/postgres ... }).withPackages (pkgs: pkgs.callPackage (... orioledb/orioledb ...))`. Unfortunately that doesn't work, because `withPackages` looses `overrideAttrs`. We tried to fix that in #488692, but failed - the interactions between `withPackages` and overriding are more complicated.

I tried a few different things to fix that, ~~but ultimately failed with all of them. So I went this way: We're now exposing a separate `buildPostgresql` function, which can be used to call the generic builder. Also added `orioledb` as an example of its usage.~~

(more text in the commits!)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513940
base-commit: 1cff068641b7c628750cd7de293b17611227e78b
