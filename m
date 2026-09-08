From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Tue, 08 Sep 2026 17:29:22 +0000
Message-ID: <561336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Previously if one override the coq package in the coqPackages scope, the withPackages and rocq-core attribute don't follow, and a wrong instance of coq will be used.

This should cause no rebuild. Will later backport because this is also present in 26.05.

Test with the following expression
Put the following expression in a local clone of nixpkgs and `nix-build` it.
It would crash, the two versions in the error message should match.
```nix
let
  version = "8.8.0";
  coqOverlay = final: prev: {
    inherit (final.myCoqPackages) coq;

    myCoqPackages = prev.coqPackages_8_8.overrideScope (
      _: prevCoqPkgs: {
        coq = prevCoqPkgs.coq.override (oldArgs: {
          buildIde = true;

          inherit version;
          rocqPackages = oldArgs.rocqPackages.overrideScope (
            _: oldRocqPackages: { rocq-core = oldRocqPackages.rocq-core.override { inherit version; }; }
          );
        });
      }
    );
  };

  pkgs = import ./. { overlays = [ coqOverlay ]; };
  lib = pkgs.lib;
in

throw ''
  withPackages returned a package of version ${lib.getVersion (pkgs.coq.withPackages (_: [ ]))}
  rocq-core returned a package of version ${lib.getVersion (pkgs.myCoqPackages.rocq-core)}
  we wanted the version ${version}
''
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561336
base-commit: 4170b86f2004994e13c3f643f6c9062ff2481689
