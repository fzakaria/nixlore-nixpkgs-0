From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] lib/types: add types.record and use it for hot attrsOf-submodule options
Date: Sun, 12 Apr 2026 07:41:51 +0000
Message-ID: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`types.record` is a fixed set of named, typed fields with optional
defaults and an optional `finalise` hook for derived defaults that
depend on the attrsOf key or sibling fields.

Unlike `submodule` it runs no evalModules fixpoint, no imports
resolution, no `_module.args` plumbing and no unmatched-definitions
tree walk; it just runs `mergeDefinitions` once per declared field.
This makes it a drop-in for heavily-instantiated
`attrsOf (submodule ...)` options whose element modules are pure data,
where the per-instance module fixpoint dominates evaluation.

`getSubOptions` emits option-shaped stubs so the manual's sub-option
listing keeps working.

This PR also converts the obvious in-tree users:

- `environment.etc.<name>`
- `systemd.tmpfiles.settings.<name>.<path>.<type>`
- `security.wrappers.<name>`
- `networking.firewall.allowed{TCP,UDP}PortRanges.*`
- `systemd.units.<name>` (and user/initrd variants)
- `security.pam.services.<name>.rules.<type>.<rule>`
- `users.users.<name>` / `users.groups.<name>`

Per-module numbers and the (minor) behavioural narrowing are in the
individual commit messages. `system.build.toplevel` of a docs-disabled
minimal system is bit-identical before/after.

Effect on a real-world config
([`nixosConfigurations.eve`](https://github.com/Mic92/dotfiles/tree/56e100f2217d9da89fce6aa97634e9d0d659c2bc/machines/eve):
151 etc,
235 units, 51 users, 74 groups, 24 pam services, 18 wrappers, ~12k drv
closure), `NIX_SHOW_STATS` on `…toplevel.drvPath`:
```
nrThunks         40639356 -> 35264254  (-13.2%)
nrFunctionCalls  25936194 -> 21854585  (-15.7%)
gc.totalBytes      4009MB -> 3673MB     (-8.4%)
maxRSS             3251MB -> 2885MB    (-11.3%)
cpuTime (med/5)    44.23s -> 43.31s     (-2.1%)
```
(measured together with #509195; the singleton fast-path contributes
~70k of the ~5.4M thunks saved, the rest is `types.record`.)

Prior art / discussion: #257511, #334680, #437972.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/509197
base-commit: b48e55bc86310fd5b15da7be3abe58079af6d4a9
