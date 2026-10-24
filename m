From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate trivial appimageTools-based packages to finalAttrs
Date: Sat, 24 Oct 2026 19:06:39 +0000
Message-ID: <578434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578434
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran this AI-generated `ast-grep` rule with `ast-grep` 0.51.0:
```yaml
id: appimage-wraptype2-finalattrs
language: Nix
rule:
  pattern:
    context: |
      let
        pname = $PNAME;
        version = $VERSION;
        src = $SRC;
        appimageContents = appimageTools.extract { inherit pname version src; };
      in
      appimageTools.wrapType2 $ATTRSET
    selector: let_expression
    # Exact AST shape rejects extra let bindings; comments remain match-significant.
    strictness: ast
constraints:
  ATTRSET:
    # Keep only the common package inherit order.
    all:
      - kind: attrset_expression
      - pattern: '{ inherit pname version src; $$$REST }'
transform:
  # Resolve `src` in finalAttrs scope; rewrite references in package attrs.
  FINAL_SRC:
    rewrite:
      source: $SRC
      rewriters:
        - finalattrs-pname
        - finalattrs-version
        - finalattrs-src
        - finalattrs-contents
  FINAL_ATTRSET:
    rewrite:
      source: $ATTRSET
      rewriters:
        - remove-package-inherit
        - finalattrs-pname
        - finalattrs-version
        - finalattrs-src
        - finalattrs-contents
  FINAL_ATTRS_BODY:
    substring:
      source: $FINAL_ATTRSET
      startChar: 1
      endChar: -2
rewriters:
  # Remove only the package identity inherit; add those attrs in the root fix.
  - id: remove-package-inherit
    rule:
      pattern:
        context: '{ inherit pname version src; }'
        selector: inherit
    fix: ''
  # Rewrite variable references, not binding names or shell text.
  # These anchored regexes constrain captured AST variable expressions, not attrset structure.
  - id: finalattrs-pname
    rule:
      pattern: $REF
      kind: variable_expression
    constraints:
      REF:
        regex: '^pname$'
    fix: finalAttrs.pname
  - id: finalattrs-version
    rule:
      pattern: $REF
      kind: variable_expression
    constraints:
      REF:
        regex: '^version$'
    fix: finalAttrs.version
  - id: finalattrs-src
    rule:
      pattern: $REF
      kind: variable_expression
    constraints:
      REF:
        regex: '^src$'
    fix: finalAttrs.src
  - id: finalattrs-contents
    rule:
      pattern: $REF
      kind: variable_expression
    constraints:
      REF:
        regex: '^appimageContents$'
    fix: finalAttrs.contents
fix: |-
  appimageTools.wrapType2 (finalAttrs: {
    pname = $PNAME;
    version = $VERSION;
    src = $FINAL_SRC;
    $FINAL_ATTRS_BODY
  })
```
(It took a REALLY LONG TIME to get this rule)
Then I ran `nix fmt`.

Part of https://github.com/NixOS/nixpkgs/issues/578068.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578434
base-commit: abf51db76be2926e7a12971df8e5ab618e42616d
