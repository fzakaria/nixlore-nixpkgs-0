From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 00:32:15 +0000
Message-ID: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This PR adds a new builder called `buildOpenSCADPackage` and a new wrapper around the Openscad package called openscad.withPackages which takes a function list of openscad packages (or a function which returns a list of openscad packages) and wraps the openscad executable with the necessary paths to access the specified libraries.

I am fairly a beginner in Openscad so this builder assumes that all of its libraries are just .scad files packed up in their own directories, which is what I have seen during my short time using the tool. Considering that possibly the biggest library (BOSL2) works that way, I feel confident that is, indeed, the whole picture, but please somebody correct me if I'm wrong.

If this gets merged, I would like to further go and package libraries like BOSL2, dotSCAD, UB.scad, etc. A full list can be found on https://openscad.org/libraries.html

## How to test
I just dropped this dirty shell in the root of my nixpkgs fork, ran `nix-shell openscad_test.nix` and then opened Openscad. Finally, I typed `include <dummylib/dummy.scad>` in the editor and it successfully rendered the sphere specified in the dummylib file, which  means that the wrapped openscad was indeed able to see said file.
```nix
let
  pkgs = import ./default.nix { };

  dummySrc = pkgs.writeTextDir "dummy.scad" "sphere(r=100);";

  dummylib = pkgs.buildOpenSCADPackage {
    pname = "dummylib";
    version = "1.0.0";
    libraryName = "dummylib";
    src = dummySrc;
  };

  openscadWrapped = pkgs.openscad.withPackages (ps: [ dummylib ]);
in
pkgs.mkShell {
  buildInputs = [ openscadWrapped ];

}
```
- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536489
base-commit: 24ae63ad91e3563ed646a5ed851691c450808cf9
