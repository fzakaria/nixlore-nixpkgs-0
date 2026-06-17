From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/specialisation: add `specialisation.<name>.toplevel` option
Date: Wed, 17 Jun 2026 01:01:09 +0000
Message-ID: <532515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532515
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useful for including specialisations built outside of the nixos module system

this could allow you to do something like this in the context of a `flake.nix`:
```nix
nixosConfigurations.config-a = nixpkgs.nix.nixosSystem {
  system = "x86_64-linux";
  modules = nixpkgs.lib.singleton {
    specialisation.test.toplevel = self.nixosConfigurations.config-b.config.system.build.toplevel;
  };
```
or iunno... maybe something like:
```nix
nixosConfigurations.mymachine = nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = nixpkgs.lib.singleton {
    specialisation.test.toplevel = self.nixosConfigurations.finix-specialisation-so-i-can-run-both-nixos-and-finix-on-this-machine.config.system.build.toplevel;
  };
```
... just sayin :man_shrugging:

---

**automation disclosure:** i wrote all the code myself, but i had `Opus 4.8` write the comments and modify some of the `description` values... because code easy, words hard

_since i wrote all the code myself i'm not sure if this is required, but thought i would include it in case_

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532515
base-commit: 709592197675b569aeaf6a68eb66365226a7c718
