From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.SessionToken: fix build with gcc15
Date: Sun, 03 May 2026 21:30:57 +0000
Message-ID: <516242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516242
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- https://hydra.nixos.org/build/326851037

```
Token.xs: In function 'get_new_byte':
Token.xs:31:7: error: too many arguments to function 'isaac'; expected 0, have 1
   31 |       isaac(&ctx->isaac_ctx);
      |       ^~~~~ ~~~~~~~~~~~~~~~
In file included from Token.xs:6:
rand.h:41:6: note: declared here
   41 | void isaac(/*_ randctx *r _*/);
      |      ^~~~~
Token.xs: In function 'XS_Session__Token__new_context':
Token.xs:84:9: error: too many arguments to function 'randinit'; expected 0, have 2
   84 |         randinit(&ctx->isaac_ctx, TRUE);
      |         ^~~~~~~~ ~~~~~~~~~~~~~~~
rand.h:39:6: note: declared here
   39 | void randinit(/*_ randctx *r, word flag _*/);
      |      ^~~~~~~~
Token.xs:85:9: error: too many arguments to function 'isaac'; expected 0, have 1
   85 |         isaac(&ctx->isaac_ctx);
      |         ^~~~~ ~~~~~~~~~~~~~~~
rand.h:41:6: note: declared here
   41 | void isaac(/*_ randctx *r _*/);
      |      ^~~~~
```

Fetched debian patch: https://sources.debian.org/patches/libsession-token-perl/1.503-3/fix-gcc15-build.patch/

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516242
base-commit: e75218a2ea22f8d6d4c265d0dd35fb569f5bc7cc
