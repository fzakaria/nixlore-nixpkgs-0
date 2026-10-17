From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] buildRustPackage: warn on redundant __structuredAttrs = true and strictDeps
Date: Sat, 17 Oct 2026 16:00:40 +0000
Message-ID: <575311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575311
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on https://github.com/NixOS/nixpkgs/pull/575297.
Causes two linux rebuilds in `nixos-install-tools` and `tests.nixos-functions.nixos-test` because the `json2x` change affects `lazy-options.json`

Largely automated using ast-grep with manual fixes for `extendMkDerviation`s extending `buildRustPackage` (found with `constructDrv = .*buildRustPackage`) as well as removing unnecessary empty lines the formatter didn't catch.

ast-grep rule
```yaml
id: sasd-rust
language: nix
fix: ""
utils:
  is-buildRustPackage:
    kind: apply_expression
    has:
      any:
        - kind: variable_expression
          regex: ^buildRustPackage$
        - kind: select_expression
          has:
            field: attrpath
            regex: (^|\.)buildRustPackage$
        - kind: apply_expression
          has:
            kind: select_expression
            any:
              - all:
                  - has:
                      kind: variable_expression
                      regex: ^buildRustPackage$
                  - has:
                      field: attrpath
                      regex: ^override$
              - has:
                  field: attrpath
                  regex: (^|\.)buildRustPackage.override$
  is-buildRustPackage-param:
    inside:
      any:
        - matches: is-buildRustPackage
        - kind: function_expression
          inside:
            kind: parenthesized_expression
            inside:
              matches: is-buildRustPackage
        - kind: let_expression
          matches: is-buildRustPackage-param
rule:
  kind: binding
  any:
    - all:
        - has:
            field: attrpath
            regex: ^__structuredAttrs$
        - has:
            field: expression
            regex: ^true$
    - has:
        field: attrpath
        regex: ^strictDeps$
  inside:
    kind: binding_set
    inside:
      any:
        - kind: attrset_expression
          matches: is-buildRustPackage-param
        - kind: rec_attrset_expression
          matches: is-buildRustPackage-param
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575311
base-commit: b60a9e2cbebe8c3c1565f99edb225a3d6fe231b1
