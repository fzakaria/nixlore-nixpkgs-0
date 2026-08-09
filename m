From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] check-meta: do not force allowUnfree for every package
Date: Sun, 09 Aug 2026 19:24:15 +0000
Message-ID: <550880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550880
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #550879.

`hasDeniedUnfreeLicense` currently reads `allowUnfree` before anything else, so **every** package forces Nixpkgs `config`. When `config` is itself a function of `pkgs` — the form `pkgs/test/config-nix-unit.nix` covers in `testStandaloneConfigFunctionPkgs` — that closes a cycle and evaluation fails with `infinite recursion`, currently on `aarch64-darwin`.

The original code tested `hasUnfreeLicense attrs` first, so for a free package the `&&` short-circuited and `allowUnfree` was never forced; every package consulted during stdenv bootstrap is free. This restores that ordering while keeping the predicate selection cached once, which is what 270c9c9792ee (#548898) set out to do:
```nix
attrs: hasUnfreeLicense attrs && !allowUnfree && deniedByPredicates attrs;
```
cc @llakala, as the author of the caching series — happy to take a different shape if you prefer one.

### Verification

Evaluating `(import ./. { system = …; config = { pkgs, lib, ... }: { allowUnfree = lib.isAttrs pkgs; }; }).config.allowUnfree`:

|                | `x86_64-linux` | `aarch64-darwin`   |
| -------------- | -------------- | ------------------ |
| before         | `true`         | infinite recursion |
| after          | `true`         | `true`             |

* `nix-build -A tests.config-nix-unit` → **8/8** (was 7/8 on `aarch64-darwin`).
* Unfree gating is unchanged. Evaluating `unrar` (unfree) and `hello` (free) against four configs gives identical results before and after:

  | config | `unrar` allowed |
  | --- | --- |
  | `{ }` | `false` |
  | `{ allowUnfree = true; }` | `true` |
  | `{ allowUnfreePredicate = p: true; }` | `true` |
  | `{ allowUnfreePackages = [ "unrar" ]; }` | `true` |

  `hello` is allowed under `{ }` in both.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Prepared with AI assistance (Claude Code, `claude-opus-5`), including this description; the commit carries an `Assisted-by:` trailer. I have reviewed the change and the reasoning above and am accountable for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550880
base-commit: ccadf4657932bb87d12967856176c5f3922e8c23
