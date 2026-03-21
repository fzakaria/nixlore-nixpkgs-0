From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Sat, 21 Mar 2026 20:46:10 +0000
Message-ID: <502029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add `subPackages` attr to build and test relevant artifacts, remove
  custom `checkPhase`
* add __darwinAllowLocalNetworking
* update comment (https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3016666366)
* use `finalAttrs.src.tag` (https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3016668229)
* remove `-failfast` switch (https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3016669901)
* fix tests by adding `export GOFLAGS=''${GOFLAGS//-trimpath/}`
* add `postInstall` to install shell completion, update meta attrs

---

## before
```
# nix-build -A ory-hydra
...
Running phase: checkPhase
?       github.com/ory/hydra       [no test files]
Running phase: installPhase
```
## after
```
# nix-build -A ory-hydra
...
Running phase: checkPhase
?       github.com/ory/hydra/v2 [no test files]
ok      github.com/ory/hydra/v2/aead    0.610s
ok      github.com/ory/hydra/v2/client  1.135s
ok      github.com/ory/hydra/v2/cmd     5.721s
ok      github.com/ory/hydra/v2/cmd/cli 2.046s
?       github.com/ory/hydra/v2/cmd/cliclient   [no test files]
?       github.com/ory/hydra/v2/cmd/clidoc      [no test files]
ok      github.com/ory/hydra/v2/cmd/server      3.593s
ok      github.com/ory/hydra/v2/consent 29.209s
?       github.com/ory/hydra/v2/consent/test    [no test files]
ok      github.com/ory/hydra/v2/driver  5.467s
ok      github.com/ory/hydra/v2/driver/config   1.030s
ok      github.com/ory/hydra/v2/flow    3.438s
ok      github.com/ory/hydra/v2/fosite  4.158s
?       github.com/ory/hydra/v2/fosite/compose  [no test files]
ok      github.com/ory/hydra/v2/fosite/handler/oauth2   3.436s
ok      github.com/ory/hydra/v2/fosite/handler/openid   3.634s
ok      github.com/ory/hydra/v2/fosite/handler/par      3.651s
ok      github.com/ory/hydra/v2/fosite/handler/pkce     3.730s
ok      github.com/ory/hydra/v2/fosite/handler/rfc7523  4.146s
ok      github.com/ory/hydra/v2/fosite/handler/rfc8628  14.009s
ok      github.com/ory/hydra/v2/fosite/handler/verifiable       4.237s
ok      github.com/ory/hydra/v2/fosite/i18n     4.388s
ok      github.com/ory/hydra/v2/fosite/integration      54.558s
?       github.com/ory/hydra/v2/fosite/integration/clients      [no test files]
?       github.com/ory/hydra/v2/fosite/internal [no test files]
?       github.com/ory/hydra/v2/fosite/internal/gen     [no test files]
ok      github.com/ory/hydra/v2/fosite/storage  3.946s
ok      github.com/ory/hydra/v2/fosite/token/hmac       2.811s
ok      github.com/ory/hydra/v2/fosite/token/jwt        2.997s
ok      github.com/ory/hydra/v2/fositex 3.074s
ok      github.com/ory/hydra/v2/health  3.287s
?       github.com/ory/hydra/v2/hsm     [no test files]
?       github.com/ory/hydra/v2/internal        [no test files]
?       github.com/ory/hydra/v2/internal/kratos [no test files]
?       github.com/ory/hydra/v2/internal/mock   [no test files]
?       github.com/ory/hydra/v2/internal/testhelpers    [no test files]
?       github.com/ory/hydra/v2/internal/testhelpers/uuid       [no test files]
ok      github.com/ory/hydra/v2/jwk     5.071s
ok      github.com/ory/hydra/v2/oauth2  105.966s
ok      github.com/ory/hydra/v2/oauth2/trust    3.430s
?       github.com/ory/hydra/v2/persistence     [no test files]
ok      github.com/ory/hydra/v2/persistence/sql 22.066s
ok      github.com/ory/hydra/v2/persistence/sql/migratest       3.910s
ok      github.com/ory/hydra/v2/spec    4.015s
?       github.com/ory/hydra/v2/test    [no test files]
?       github.com/ory/hydra/v2/test/mock-cb    [no test files]
?       github.com/ory/hydra/v2/test/mock-client        [no test files]
?       github.com/ory/hydra/v2/test/mock-lcp   [no test files]
ok      github.com/ory/hydra/v2/x       4.518s
?       github.com/ory/hydra/v2/x/events        [no test files]
ok      github.com/ory/hydra/v2/x/oauth2cors    4.768s
?       github.com/ory/hydra/v2/x/swagger       [no test files]
checkPhase completed in 1 minutes 58 seconds
Running phase: installPhase
...
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502029
base-commit: 4747f2a15c300035ef0ebb088d25948ee38c0ae0
