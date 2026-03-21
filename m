From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sat, 21 Mar 2026 20:47:23 +0000
Message-ID: <502030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add `subPackages` attr which will find and build all targets,
  including tests
* app/tests require `version` or `VERSION` env var to match a specific
  pattern otherwise will throw a configuration error
* add versionCheckPhase and prepend version w/ `v` in ldflags
* add __darwinAllowLocalNetworking
* remove `commit` variable, general clean up of module
* add `postInstall` phase to install shell completions
* update meta attr

---

## before
```
# nix-build -A oathkeeper
...
Running phase: checkPhase
?       github.com/ory/oathkeeper       [no test files]
Running phase: installPhase
```
## after
```
# nix-build -A oathkeeper
...
Running phase: checkPhase
?       github.com/ory/oathkeeper       [no test files]
ok      github.com/ory/oathkeeper/api   1.449s
ok      github.com/ory/oathkeeper/cmd   0.818s
?       github.com/ory/oathkeeper/cmd/clidoc    [no test files]
?       github.com/ory/oathkeeper/cmd/server    [no test files]
ok      github.com/ory/oathkeeper/credentials   3.531s
ok      github.com/ory/oathkeeper/driver        1.471s
ok      github.com/ory/oathkeeper/driver/configuration  2.423s
ok      github.com/ory/oathkeeper/helper        3.470s
?       github.com/ory/oathkeeper/internal      [no test files]
?       github.com/ory/oathkeeper/internal/cloudstorage [no test files]
?       github.com/ory/oathkeeper/internal/httpclient/client    [no test files]
?       github.com/ory/oathkeeper/internal/httpclient/client/api        [no test files]
?       github.com/ory/oathkeeper/internal/httpclient/models    [no test files]
ok      github.com/ory/oathkeeper/metrics       2.819s
ok      github.com/ory/oathkeeper/middleware    3.427s
?       github.com/ory/oathkeeper/pipeline      [no test files]
ok      github.com/ory/oathkeeper/pipeline/authn        7.434s
ok      github.com/ory/oathkeeper/pipeline/authz        5.449s
ok      github.com/ory/oathkeeper/pipeline/errors       5.650s
ok      github.com/ory/oathkeeper/pipeline/mutate       5.402s
ok      github.com/ory/oathkeeper/proxy 5.432s
ok      github.com/ory/oathkeeper/rule  7.267s
?       github.com/ory/oathkeeper/spec  [no test files]
?       github.com/ory/oathkeeper/test/bearer-token/okapi       [no test files]
?       github.com/ory/oathkeeper/test/e2e/okapi        [no test files]
?       github.com/ory/oathkeeper/test/e2e/okclient     [no test files]
?       github.com/ory/oathkeeper/x     [no test files]
?       github.com/ory/oathkeeper/x/header      [no test files]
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502030
base-commit: c510ce00a47128a155f9615d8ba6e53bbafb1dbd
