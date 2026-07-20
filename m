From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] various: partially apply prefix/suffix/infix checks
Date: Mon, 20 Jul 2026 14:35:09 +0000
Message-ID: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/519085, I made these functions much friendlier to partial application. Partial application prevents an `isPath` check, and when possible, gets some values "ready" in `let` bindings.

This PR partially applies critical calls to these functions. There will be lots of leaf instances that don't matter - I selected these by adding temporary tracing to the relevant functions, then evaluating my config and removing instances. Here's the amount of calls to each function we save:

hasPrefix: 4820 -> 1314
hasSuffix: 1437 -> 99
hasInfix: 804 -> 88
removePrefix: 1136 -> 956
removeSuffix: 265 -> 53

hasPrefix and removePrefix still have a lot of calls - those are taken care of in #542030 and #542035 respectively. After those, they go down to much more respectable counts.

Here's the stats diff for `pkgs.firefox` from this PR:
```json
{
  "attrset": {
    "lookups": "-0.13%",
    "merges": "+0.03%",
    "mergeCopies": "+0.01%"
  },
  "list": {
    "concats": "+0%"
  },
  "parser": {
    "expressions": null
  },
  "memoryBytes": {
    "envs": "-0.22%",
    "list": "-1.23%",
    "sets": "+0.01%",
    "symbols": "+0.03%",
    "values": false,
    "total": "-0.02%"
  },
  "speed": {
    "primops": "-1.07%",
    "functionCalls": "-0.21%",
    "thunksMade": "-0.1%",
    "thunksAvoided": "-0.8%"
  }
}
```
And for a minimal NixOS config:
```
NIX_SHOW_STATS_PATH=after.json NIX_SHOW_STATS=1 nix eval --impure --expr '
  let nixos = import ./nixos/lib/eval-config.nix {
    modules = [ ./nixos/modules/profiles/minimal.nix
      { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
        boot.loader.grub.devices = ["/dev/sda"]; } ];
  }; in nixos.config.system.build.toplevel
  '
```
```json
{
  "attrset": {
    "lookups": "-0.01%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memoryBytes": {
    "envs": "-0.06%",
    "list": "+0%",
    "sets": "+0%",
    "symbols": "+0.03%",
    "values": false,
    "total": "-0.01%"
  },
  "speed": {
    "primops": "-0.19%",
    "functionCalls": "-0.04%",
    "thunksMade": "-0.04%",
    "thunksAvoided": "-0.14%"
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543869
base-commit: 60b616936e1e28aac2456e5020dd57c2b5de197d
