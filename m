From: "ElieLP" <ElieLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] localsend: fix blank text rendering on aarch64-linux
Date: Thu, 09 Jul 2026 17:09:37 +0000
Message-ID: <540057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540057
X-GitHub-Login: ElieLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-linux`, LocalSend renders all text blank/invisible while bundled
font assets (the MaterialIcons glyphs) draw fine. The Flutter engine on aarch64
fails to load the platform/system font, so every widget using the default font
family — which the app leaves `null` on Linux, deferring to the system font —
shows nothing. This affects both this from-source build and upstream's prebuilt
binaries; no fontconfig / software-GL workaround helps.

Upstream issue: https://github.com/localsend/localsend/issues/2873

### Fix

Bundle Roboto as an app asset and set it as the default `ThemeData.fontFamily`,
so text is drawn from a bundled font exactly like the icons already are. Scoped
to `aarch64-linux` via `lib.optionalString stdenv.hostPlatform.isAarch64`, so
**x86_64-linux builds are byte-identical to before** (verified: same `.drv` hash).

The Yaru color-mode theme is unaffected — it already uses Yaru's own bundled
Ubuntu font, which renders on aarch64 for the same reason the icons do.

## Things done

- Built on platform:
  - [ ] x86_64-linux — *unaffected; evaluates to the same derivation as before (no-op)*
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files — launched `localsend_app`; text now renders (was blank before)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking — *n/a, bugfix*
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) — *prepared with AI assistance, disclosed via an `Assisted-by:` commit trailer*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540057
base-commit: fb4012178a774e435483db3e19e3b73ab0b1c1f7
