From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] godot: add C++ modules to godot and godot-mono
Date: Fri, 06 Mar 2026 00:34:02 +0000
Message-ID: <497034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497034
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows users to declaratively compose a custom Godot build with third-party C++ modules (e.g. [LimboAI](https://github.com/limbonaut/limboai), [GodotSteam](https://codeberg.org/godotsteam/godotsteam)) without maintaining a fork of the engine. Modules are copied to a writable build directory at compile time since SCons builds them in-tree alongside the engine.

Example shell.nix
```nix

{ pkgs ? import <nixpkgs> {} }:

let
  limboai = pkgs.buildGodotModule rec {
    name    = "limboai";
    version = "1.7.0";
    src = pkgs.fetchFromGitHub {
      owner = "limbonaut";
      repo = "limboai";
      tag = "v${version}";
      sha256 = "sha256-5cMOGLY39B60ECsWtHedyTHcOHhIQaFeY80e/rKdyGk=";
    };
  };

  my-godot-mono = pkgs.godot-mono.override {
    godotModules = [ limboai ];
  };
in
  pkgs.mkShell {
    buildInputs = [ my-godot-mono];
  }

```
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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/497034
base-commit: 1132257b2c1773478e229221f2291bd3de9a581e
