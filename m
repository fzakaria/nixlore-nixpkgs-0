From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keto: run upstream test suite
Date: Sat, 21 Mar 2026 20:44:11 +0000
Message-ID: <502025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fix test suite not running as part of build, use default `checkPhase`
* fix ldflag by prepending `v` to version
* add versionCheckPhase and define meta.mainProgram
* add `postInstall` to add shell completions
* add __darwinAllowLocalNetworking, __structuredAttrs
* simplify comment
  (https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3016679780)
* use `src.tag` (https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3016680715)
* update `meta` attrs

---

## before
```
# nix-build -A ory-hydra
...
Running phase: checkPhase
?       github.com/ory/keto       [no test files]
Running phase: installPhase
```
## after
```
# nix-build -A ory-hydra
...
Running phase: checkPhase
?       github.com/ory/keto     [no test files]
ok      github.com/ory/keto/cmd 0.477s
ok      github.com/ory/keto/cmd/check   0.879s
?       github.com/ory/keto/cmd/clidoc  [no test files]
ok      github.com/ory/keto/cmd/client  1.200s
ok      github.com/ory/keto/cmd/expand  1.595s
?       github.com/ory/keto/cmd/helpers [no test files]
ok      github.com/ory/keto/cmd/migrate 2.088s
ok      github.com/ory/keto/cmd/namespace       2.290s
ok      github.com/ory/keto/cmd/relationtuple   2.621s
?       github.com/ory/keto/cmd/server  [no test files]
ok      github.com/ory/keto/cmd/status  3.172s
?       github.com/ory/keto/contrib/docs-code-samples/expand-api-display-access/00-create-tuples        [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/expand-api-display-access/01-expand-beach [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/list-api-display-objects/00-create-tuples [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/list-api-display-objects/01-list-PM       [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/list-api-display-objects/02-list-coffee-break     [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/simple-access-check-guide/00-write-direct-access  [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/simple-access-check-guide/01-check-direct-access  [no test files]
?       github.com/ory/keto/contrib/docs-code-samples/simple-access-check-guide/99-cleanup      [no test files]
ok      github.com/ory/keto/embedx      2.815s
ok      github.com/ory/keto/internal/check      2.712s
ok      github.com/ory/keto/internal/check/checkgroup   3.175s
ok      github.com/ory/keto/internal/driver     3.240s
ok      github.com/ory/keto/internal/driver/config      4.007s
ok      github.com/ory/keto/internal/e2e        52.580s
ok      github.com/ory/keto/internal/expand     4.236s
?       github.com/ory/keto/internal/httpclient [no test files]
ok      github.com/ory/keto/internal/namespace  4.422s
?       github.com/ory/keto/internal/namespace/ast      [no test files]
?       github.com/ory/keto/internal/namespace/namespacehandler [no test files]
?       github.com/ory/keto/internal/persistence        [no test files]
ok      github.com/ory/keto/internal/persistence/sql    4.343s
ok      github.com/ory/keto/internal/persistence/sql/migrations/migratest       5.435s
ok      github.com/ory/keto/internal/persistence/sql/migrations/uuidmapping     4.650s
ok      github.com/ory/keto/internal/relationtuple      4.939s
ok      github.com/ory/keto/internal/schema     5.190s
?       github.com/ory/keto/internal/x  [no test files]
ok      github.com/ory/keto/internal/x/dbx      5.289s
ok      github.com/ory/keto/internal/x/graph    5.485s
ok      github.com/ory/keto/internal/x/validate 5.065s
ok      github.com/ory/keto/ketoapi     5.269s
ok      github.com/ory/keto/ketoctx     5.076s
?       github.com/ory/keto/ketodriver  [no test files]
?       github.com/ory/keto/spec        [no test files]
?       github.com/ory/keto/x/events    [no test files]
checkPhase completed in 58 seconds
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502025
base-commit: eb50086016909127ddf11c3a263ef3a45c35a665
