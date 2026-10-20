From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] element-{desktop,web-unwrapped}: 1.12.30 -> 1.12.33, use electron 44
Date: Tue, 20 Oct 2026 19:37:13 +0000
Message-ID: <576521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576521
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.33
Diff: https://github.com/element-hq/element-web/compare/v1.12.30...v1.12.33

This PR relates to #576496 . Electron is unpinned from Electron 42 to Electron 44. Currently that is `44.9.1` and upstream specifies `44.4.5` in `apps/desktop/package.json`.

In `1.12.31` a new unpublished (on npm) dependency was added: `@element-hq/element-call-component`. Upstream says in their node setup action:

> Temporary, until @element-hq/element-call-component is published to npm. As a git dependency it is built on install by its `prepare` script, and pnpm runs that build in a checkout inside its store. pnpm/action-setup puts the store under ~/setup-pnpm/node_modules/.bin, and front-end tooling treats anything under a node_modules path as third-party code: Element Call's Babel and React Compiler passes skip its sources and its tsconfig is ignored, producing a bundle no local build produces, and almost no type declarations. Pointing the store elsewhere is the only fix available on this side; the proper fix is publishing the package, or making its `prepare` build path-independent.

But we disable pnpm install scripts, so building from source failed with the old approach. I see multiple options here:

1. wait out until they publish the call component to npm
2. build the call component in a separate derivation and use the old build approach
3. use the official element web release artifact

I chose option 3, but if that is not good, please say so and i can change that back.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576521
base-commit: 294fd7a700803a2b6a4ed56b94a1bbff6e02367f
