From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib.types: small performance improvements
Date: Tue, 04 Aug 2026 18:58:15 +0000
Message-ID: <549252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549252
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught the first change while reading this and decided to throw in some other stuff.

Stats diff for a minimal NixOS config:
```nix
 NIX_SHOW_STATS_PATH=after.json NIX_SHOW_STATS=1 nix eval --impure --expr '
    let nixos = import ./nixos/lib/eval-config.nix {
      modules = [
        ./nixos/modules/profiles/minimal.nix
        { 
          fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
          boot.loader.grub.devices = [ "/dev/sda" ]; 
        } 
      ];
    }; in nixos.config.system.build.toplevel
    '
```
```json
{
  "attrset": {
    "lookups": "-0.02%",
    "merges": "-0%",
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-0.2%",
    "list": "-0.02%",
    "sets": "-0.02%",
    "symbols": "+0%",
    "values": "-0.09%",
    "total": "-0.08%"
  },
  "speed": {
    "primops": "-0%",
    "functionCalls": "-0.18%",
    "thunksMade": "-0.14%",
    "thunksAvoided": "-0.19%"
  }
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549252
base-commit: 13282248f8790ff148d93ed4c772fe52a0edb8c5
