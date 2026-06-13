From: "adamyi" <adamyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ib-tws: init at 10.45.1j
Date: Sat, 13 Jun 2026 15:38:19 +0000
Message-ID: <531400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531400
X-GitHub-Login: adamyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Re-introduces Interactive Brokers Trader Workstation (TWS) as an unfree package.
The previous `ib-tws` was stuck on the ~2015 952.x build, could no longer connect
to IBKR (#40784), was marked broken in #324591, and removed alongside
`ib-controller` in #327306. There was also a request to bring it back (#397323).

Modern TWS ships as an install4j self-extracting installer bundling its own JRE,
so this carves the install4j payload out of the `.sh`, patchelfs the bundled JRE,
runs the installer headless into `$out`, and redirects runtime config to
`$HOME/.tws`. IBKR publishes no per-version installer URL — only rolling channels
— so `src` tracks the `stable` channel and `passthru.updateScript` re-pins the
hash on bump; an upstream rotation surfaces as a hash mismatch and is resolved by
a version bump.

Only `ib-tws` is re-added (`ib-controller` is out of scope), and no `throw` alias
was left behind after the removal, so the attribute is clean to reuse.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531400
base-commit: 9b439103d12d561bb1e0c519f6410823edbffaaf
