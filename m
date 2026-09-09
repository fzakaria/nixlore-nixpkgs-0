From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages: withPackage should use coq from the scope
Date: Wed, 09 Sep 2026 10:09:22 +0000
Message-ID: <561553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561553
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously if one override the coq package in the coqPackages scope, the withPackages attribute don't follow, and a wrong instance of coq will be used.

This backports https://github.com/NixOS/nixpkgs/pull/561336 to 26.05.

Sorry for creating another PR, I didn't know that I should PR to release-26.05.

Expression to test it
All of these should return the same version, which is not the case before this commit.
```nix
let
  nixpkgs = ./.;
  version = "9.0.0";

  coqOverlay = final: prev: {
    inherit (final.ens-coqPackages_9_0) coq;

    ens-coqPackages_9_0 =
      let
        self = prev.coqPackages_9_0.overrideScope (
          _: prevCoqPkgs: {
            coq =
              let
                coq' = prevCoqPkgs.coq.override (oldArgs: {
                  buildIde = true;

                  inherit version;
                  rocqPackages = oldArgs.rocqPackages.overrideScope (
                    _: oldRocqPackages: { rocq-core = oldRocqPackages.rocq-core.override { inherit version; }; }
                  );
                });
              in
              coq';
          }
        );
      in
      self;
  };

  pkgs = import nixpkgs { overlays = [ coqOverlay ]; };
  inherit (pkgs) lib;
in
throw ''
  coq.withPackages: ${lib.getVersion (pkgs.coq.withPackages (self: [ self.stdlib ]))}
  coq: ${lib.getVersion pkgs.coq}
  wanted: ${version}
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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561553
base-commit: 942049f010bd711283c5071453fcaa4e01ca6d33
