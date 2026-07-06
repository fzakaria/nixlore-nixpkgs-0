From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailspring: fix linux desktop file, package using darwin .app
Date: Mon, 06 Jul 2026 23:01:06 +0000
Message-ID: <539093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539093
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #538021

Closes #538956

---

This PR fixes the missing Linux `.desktop` file and icons, and packages Mailspring using a proper macOS `.app` bundle instead of the generic electron wrapper.

Rather than patching the `Mailspring.desktop.in` template in our Nix derivation, we let the upstream `build.js` handle the templating. We achieve this by letting the script run, but patching out the calls to [mkrpm](https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js#L458-L461) and [mkdeb](https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js#L426-L429) (as well as removing the [darwin zip compression](https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js#L376-L380)).

This ensures that if the `.desktop` template changes upstream in the future, the build will not fail.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539093
base-commit: 9600ca6f94bd53335ce7c6a9a88446b2beac3dc8
