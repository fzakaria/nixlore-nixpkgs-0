From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] steelix: build grammars from source
Date: Fri, 10 Jul 2026 08:49:29 +0000
Message-ID: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comments in #529840.

Currently does not build yet since there are grammars missing.

List of missing grammars:
```nix
# nix-instantiate --eval --expr 'let pkgs = import ./. {}; locked = pkgs.lib.importJSON ./pkgs/by-name/st/steelix/grammars.json; in builtins.attrNames (pkgs.lib.filterAttrs (name: _: !(builtins.hasAttr ("tree-sitter-" + name) pkgs.steelix.tree-sitter-grammars)) locked)'

[ "basic" "c3" "chuck" "concerto" "cython" "doxyfile" "drools" "ebnf" "eiffel" "embedded-perl" "flatbuffers" "freebasic" "glimmer-javascript" "glimmer-typescript" "gnuplot" "go-format-string" "haskell-literate" "haxe" "hdl" "jjrevset" "jjtemplate" "kcl" "kconfig" "klog" "less" "lua-format-string" "luap" "nearley" "penrose" "picat" "proverif" "ptx" "requirements" "ripple" "robots-txt" "rpmspec" "rshtml" "scfg" "shellcheckrc" "slisp" "ssh-client-config" "strictdoc" "styx" "systemverilog" "tolk" "tql" "wikitext" ]
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540253
base-commit: 6846d66d0536102ebe13c0429d3115cd95c602c9
