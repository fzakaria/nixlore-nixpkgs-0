From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openscadPackages.bosl2: init at 2.0.749
Date: Wed, 12 Aug 2026 00:23:13 +0000
Message-ID: <551689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551689
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/pull/536489 merge, we can start packaging OpenSCAD libraries now. I believe the first one should probably the most important one: [BelfrySCAD/BOSL2](https://github.com/BelfrySCAD/BOSL2)

One may test this using this simple shell:
```
let
  pkgs = import ./default.nix { };
in
pkgs.mkShell {
  buildInputs = [
    (pkgs.openscadPackages.openscad.withPackages (ps: [ ps.bosl2 ]))
  ];
  shellHook = ''
    openscad -o test.3mf - <<EOF
    include <BOSL2/std.scad>

    cube(1);

    EOF
    rm test.3mf
  '';
}
```
This should be easily auto-updateable by the robot thingie, will look into it.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551689
base-commit: 2db4ad647b2cd2388f213d1c8e21cf8dd54ddc42
