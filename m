From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] harper-desktop: check installed bundle version and executable
Date: Fri, 16 Oct 2026 21:18:46 +0000
Message-ID: <574988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574988
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add installation checks for the prebuilt Harper Desktop app: read `CFBundleShortVersionString` and require an exact match with the package version; read `CFBundleExecutable` and require a nonempty name pointing to an executable in `Contents/MacOS`.

Depends on #574906 (2.13.0). This branch starts at its exact head, `6fed84c1e186f40f8be80e9e8c582c3afed52e05`; until that update merges, the diff also includes the version bump.

The plist-reading approach follows [BetterDisplay](https://github.com/NixOS/nixpkgs/blob/6fed84c1e186f40f8be80e9e8c582c3afed52e05/pkgs/by-name/be/betterdisplay/package.nix) and Cyberduck. The explicit comparison enforces the exact marketing version.

### Validation

- aarch64-darwin package build and installation checks pass locally (local daemon sandbox disabled).
- Three disposable override builds fail during installCheckPhase: incorrect bundle version, missing declared executable, and removed executable permissions.
- Final installed Applications tree is byte-identical to the unmodified 2.13.0 output.
- The installed bundle passed Apple’s signature verifier; automated signature verification is excluded to preserve strict sandbox compatibility.
- nixfmt and git diff --check pass. nixpkgs-vet passes on the final revision (`47d776493069a20bd6f33a0d3a339af6b83d7e00`).
- [Final hosted nixpkgs-review passed with sandbox=true](https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/38970810328) at commit `47d776493069a20bd6f33a0d3a339af6b83d7e00`; the build and installation checks passed.

Implementation and PR text assisted by Codex (GPT-6). This remains a draft for human review.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574988
base-commit: 428fff654fc95eac31eab82cee0d1406e83508d9
