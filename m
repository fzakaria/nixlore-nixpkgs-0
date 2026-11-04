From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitwarden-desktop: fix closing to the tray
Date: Wed, 04 Nov 2026 12:54:30 +0000
Message-ID: <583181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583181
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

```diff
 on(window close)
- await background preference; preventDefault()
+ read cached background preference; preventDefault() synchronously
```

Backport the tray handler and its regression tests from [bitwarden/clients#23661](https://github.com/bitwarden/clients/pull/23661), merged on October 30. The fetchpatch is pinned to [6f1f1ea](https://github.com/bitwarden/clients/commit/6f1f1ea8d38b1a03783824dc1e6f632ea839ead3), and includes only the tray implementation/tests, not the unrelated window-lifecycle changes in that commit.

The latest released desktop version checked was [2026.10.3](https://github.com/bitwarden/clients/releases/tag/desktop-v2026.10.3) (November 2). Its [tray handler](https://github.com/bitwarden/clients/blob/desktop-v2026.10.3/apps/desktop/src/main/tray.main.ts) still awaits the preference before cancelling close, so updating from nixpkgs' 2026.10.0 alone does not provide this fix. A backport is therefore still needed.

## Evidence

- **Before (released source):** Electron may finish the close before the asynchronous handler calls `preventDefault()`.
- **After (upstream source):** the observable updates a cached boolean; close cancellation is synchronous, and the window being closed is the one hidden. With background mode disabled, close is allowed and quitting is marked synchronously.
- Upstream regression coverage is included but is not claimed as executed by this package build.

## Merge Danger

**Door:** two-way

**Blast Radius:** desktop

Changes window-close behavior only; the full upstream lifecycle refactor is not backported.

Build evidence: `nix build --no-link --print-out-paths --impure --expr '(import ./. { system = "aarch64-darwin"; }).bitwarden-desktop'` succeeded, producing `/nix/store/yb6xzamlkid843k30j8b99i9z2wdkzin-bitwarden-desktop-2026.10.0`. The fetched tray implementation and test file applied cleanly. Jest and interactive close-to-tray behavior were not tested. The build emitted packaging warnings about a missing `desktop_proxy.darwin-arm64` input and `@napi-rs/cli`; no runtime correctness is claimed from the successful build. The build ran without sandboxing.

Prepared with an AI coding assistant; I reviewed and tested the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583181
base-commit: 13e53762c5afaf384d4614e94527a9ccfafe41d0
