From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib/services/service: add flags and flagFormat options
Date: Sun, 26 Jul 2026 17:11:16 +0000
Message-ID: <546008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546008
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebases #509595, and implements its [suggestion](https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113562002) to order flags after `argv` (while still allowing the user control over arg order by `mkOrder`):

- Adds declarative command-line construction to modular services, so service modules stop hand-rolling `argv` out of `concatMap`/`optional` chains.

- `process.flags` is an `attrListWith` of flag name to value. `null` omits the flag, booleans render per `explicitBool`, and strings, paths and integers become the option's argument. Paths are coerced to their store path, matching `argv`. The list form allows a flag to be repeated: `[ { "--host" = "a"; } { "--host" = "b"; } ]`.

- `process.flagFormat` maps a flag name to an option spec for `lib.cli.toCommandLine`, controlling the option prefix, the separator between option and argument, and whether booleans are spelled out. The default renders the key verbatim with the argument as a separate `argv` entry.

- `pkgs/by-name/sn/snid/service.nix` is converted as the first consumer.

## Ordering

`attrListWith` re-emits every flag as an `lib.mkOrder` definition, so `flags` and `argv` share a single ordering space. A flag carrying no ordering property of its own is placed at priority 1250, between `lib.modules.defaultOrderPriority` (1000) and `lib.mkAfter` (1500). That gives three guarantees:

- plain flags follow the command name and any other plain `argv` arguments;
- `lib.mkAfter` on `argv` still lands after the flags, which is how trailing positional arguments are expressed;
- an explicit `lib.mkOrder` on a flag is honoured verbatim against `argv`, so a sub-command can sit between two groups of flags.
```nix
argv = mkMerge [ (mkBefore [ "/bin/gt" ]) (mkOrder 800 [ "server" ]) (mkAfter [ "TRAILING" ]) ];
flags = mkMerge [ { listen = "a"; } { disable-landlock = mkOrder 600 true; } ];
=> [ "/bin/gt" "--disable-landlock" "server" "--listen" "a" "TRAILING" ]
```
One wart, documented on the option: because 1250 is substituted for flags without an ordering property, `lib.mkOrder 1000` on a flag is indistinguishable from leaving it unadorned. Use a priority next to 1000, such as 999 or 1001, to order a flag around plain `argv` entries.

`lib/services/test.nix` covers the default and a custom `flagFormat`, each value kind, the repeated-flag list form, and the ordering case above.

## Out of scope

- A read-only composed `process.commandLine` (`argv` ++ rendered flags) as a later refinement. Three sites read `config.process.argv` today and would need migrating: `nixos/modules/system/service/systemd/service.nix:112`, `pkgs/by-name/gh/ghostunnel/service.nix:223`, `nixos/modules/system/service/systemd/test.nix:91`. Worth flagging because an unmigrated reader would silently drop flags.
- `process.env`, now proposed as `process.environment` in #545521. Inheriting from the parent environment, and how that interacts with ordering, still needs a design.
- A dedicated option controlling `argv[0]`, and the wider sub-command and positional-argument discussion, including that flags can differ per service manager.

## Notes for merging

The first commit cherry-picks the test fix from #545732 and drops out once that merges; without it `nix-instantiate --eval lib/services/test.nix` is broken on `master`.

#545521 also touches `lib/services/service.nix` and `lib/services/test.nix`, so whichever of the two lands second needs a small rebase.

Assisted-by: claude-opus-5

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - `nix-build -A nixosTests.snid`
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
    - `nix-instantiate --eval lib/services/test.nix`
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546008
base-commit: 38352561a0b868ad8f31c8125de3c6395c70ff42
