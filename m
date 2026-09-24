From: "RobertPlant" <RobertPlant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paswitch-rs: init at 0.5.0
Date: Thu, 24 Sep 2026 16:12:45 +0000
Message-ID: <566562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566562
X-GitHub-Login: RobertPlant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`paswitch-rs` swaps all PulseAudio output to a sink matched by name, description, or any other `pactl list` attribute, instead of by its numeric id. It also lists sinks and offers interactive selection.

Homepage: https://github.com/RobertPlant/paswitch-rs — ~25k downloads on [crates.io](https://crates.io/crates/paswitch-rs).

`pactl` is called at runtime, so its store path is substituted in at build time, matching the approach already used by `wayvr` (`pkgs/by-name/wa/wayvr/package.nix`).

I am the upstream author of this package.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### Notes on the checks above

`nixpkgs-review` was run as `nixpkgs-review rev HEAD --no-shell -p paswitch-rs`, scoped to the single package with `-p`. The unscoped run fails during `nix-env` package enumeration on current master, unrelated to this PR:

```
error: attribute 'cudatoolkit' missing
at pkgs/development/haskell-modules/configuration-nix.nix:225:27
```

`pkgs.cudatoolkit` no longer exists at the top level, while `haskellPackages.cuda` still references it. Result of the scoped run:

```
--------- Report for 'x86_64-linux' ---------
1 package built:
paswitch-rs
```

The upstream test suite (15 tests) runs during the build via `cargoCheckHook`. There is no `passthru.tests` or `versionCheckHook` because the binary requires a live PulseAudio server for every code path and currently has no `--version` flag; I will add `--version` upstream and follow up with `versionCheckHook`.

## Automation/AI disclosure

This PR was prepared with Claude Code (claude-opus-5), disclosed per the automation/AI policy with `Assisted-by:` trailers on both commits. The package expression, the hashes, and the `nixpkgs-review` run were produced and verified by that tooling; I have reviewed the result and am accountable for it.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566562
base-commit: 1229f8c0487e88c946640b0ceab6f49a2b031aae
