From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] lib.options: several small performance cleanups
Date: Thu, 07 May 2026 20:25:26 +0000
Message-ID: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting fast at this! Most of these are very small savings, but 0.1% of 4 million function calls is still 4 thousand function calls saved. Hash is the same before/after for both a minimal NixOS config and my own. Stats diff:
```sh
NIX_SHOW_STATS=1 \
nix-instantiate -I nixpkgs=. --eval -E '
  let nixos = import ./nixos/lib/eval-config.nix {
    modules = [
      ./nixos/modules/profiles/minimal.nix
      { 
        fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; }; 
        boot.loader.grub.devices = ["/dev/sda"];
      }
    ];
  }; in nixos.config.system.build.toplevel.drvPath
'
```
```json
{
  "attrset": {
    "lookups": "-0.11%",
    "merges": "-0.69%",
    "mergeCopies": "-0.09%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-0.25%",
    "list": "-0.1%",
    "sets": "-0.07%",
    "symbols": null,
    "values": false,
    "total": "-0.12%"
  },
  "speed": {
    "primops": "-0.07%",
    "functionCalls": "-0.1%",
    "thunksMade": "-0.1%",
    "thunksAvoided": "-0.22%"
  }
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517802
base-commit: 49c914304ddcda7974dbda34e0519b1cf8621b93
