From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Mon, 26 Oct 2026 20:54:57 +0000
Message-ID: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression when building a NixOS configuration with `CONFIG_MODULES=n`.

Commit 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67 ("aggregateModules: Restrict pathsToLink") made it so the no-module branch is never taken because $out/lib/modules always exists.

Fix the condition by checking if the number of files in $out/lib/modules is zero instead. This will also still work if buildEnv is modified so that the pathsToLink are not created if they don't exist in the paths.

I also did a bit of cleanup:
* changed the messages printed by the script to be clearer,
* wrapped the script in a subshell to prevent nullglob and extglob from leaking to the rest of the builder and the exit from exiting the builder,
* removed unused sourcing of `${stdenvNoCC}/setup` since `buildEnv` was migrated to use the default `mkDerivation` builder, and
* added `depmod` to `nativeBuildInputs` and enabled `strictDeps` to make it more compatible with cross-compilation (I didn't test cross compilation).

## Testing

I tested those changes with this file:
```nix
let
  nixpkgs = import ./default.nix { };
  inherit (nixpkgs) lib pkgs;
in
{
  withMultiplePaths = pkgs.aggregateModules [
    (lib.getOutput "modules" pkgs.linuxPackages.kernel)
    pkgs.linuxPackages.bcachefs
  ];
  withModules = pkgs.aggregateModules [ (lib.getOutput "modules" pkgs.linuxPackages.kernel) ];
  withoutModules = pkgs.aggregateModules [ pkgs.emptyDirectory ];
}
```
and by comparing the outputs of the derivations between `master` with the change and before 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67:
```console
$ diff -r /nix/store/baw7xwcvcc39jr7kqmz967ph3lgss0qs-kernel-modules /nix/store/1mwzbj4q4awhfcp3f6jfy5d3m6h7bdvv-kernel-modules
Only in /nix/store/baw7xwcvcc39jr7kqmz967ph3lgss0qs-kernel-modules: etc
$ diff -r /nix/store/ajmp2ajq186nj6yprw86llhmhc8b8i5x-kernel-modules /nix/store/7raj2iiy34ykc3scasbfjpsh7r3n26ya-kernel-modules
Only in /nix/store/ajmp2ajq186nj6yprw86llhmhc8b8i5x-kernel-modules: etc
$ diff -r /nix/store/mcra3h792linyk4dvk6xk8b368vcbabw-kernel-modules /nix/store/yfsn97in4vvjc02n4l9x0wr1ds3332m2-kernel-modules
Only in /nix/store/mcra3h792linyk4dvk6xk8b368vcbabw-kernel-modules: etc
Only in /nix/store/mcra3h792linyk4dvk6xk8b368vcbabw-kernel-modules: lib
```
The `etc` and `lib` changes are because of the change to `pathsToLink` in 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67, but otherwise there is no change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (didn't use LLM).
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579390
base-commit: ee18a96b29853e3e15ded86922b02124b051d921
