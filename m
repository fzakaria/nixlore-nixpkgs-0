From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: fix withExtraComponents build
Date: Wed, 03 Jun 2026 12:17:36 +0000
Message-ID: <527528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527528
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `google-cloud-sdk.withExtraComponents` builds by preventing Google’s bundled Python component from being reintroduced through the component dependency graph.

`package.nix` already removes `platform/bundledpythonunix` from the main SDK output because nixpkgs wraps the SDK with its own Python(#303426 #344957). However, `withExtraComponents` builds components from `components.json`, and the default `alpha`/`beta -> core` dependency closure pulled in `bundled-python3-unix` again.

This PR strips `bundled-python3*` components and dependency edges when `update.sh` generates `components.json`, removes stale `.install/bundled-python*` metadata from the installed SDK, and adds a passthru test for the failing `gke-gcloud-auth-plugin` component.

This also reverts the Tcl/Tk component inputs added by ed4596bd9611 (google-cloud-sdk: fix build, #468388), since the bundled Python component that needed _tkinter support is no longer generated.

Resolves #527193

Related old issue/pr:
- #468388
- #469521

## Verification

Built the originally failing expression against this checkout:
```bash
nix build --impure --expr '
  let
    p = import ./. { system = builtins.currentSystem; };
  in
    p.google-cloud-sdk.withExtraComponents [
      p.google-cloud-sdk.components.gke-gcloud-auth-plugin
    ]
'
```
Also built the new passthru test:
```bash
nix build .#google-cloud-sdk.tests.gke-gcloud-auth-plugin
```
Both builds pass.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/527528
base-commit: 56512ae9293619a89136121ea994fdd9dbd4794b
