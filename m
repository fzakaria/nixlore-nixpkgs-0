From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocis: apply patch to fix broken kopano tarball, migrate to fetcherVersion = 3
Date: Fri, 24 Apr 2026 22:37:24 +0000
Message-ID: <513204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513204
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds a local patch that removes the `kpop` dependency from `services/idp`, whose upstream tarball (`https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz`) is no longer served by kopano.io. The patch is adapted from the upstream fix ([owncloud/ocis#12043](https://github.com/owncloud/ocis/pull/12043), first released in **v8.0.1**) since oCIS is pinned to 5.0.9 in nixpkgs and the upstream diff doesn't apply to that version.
- Migrates `pnpmDeps` from `fetcherVersion = 1` to `fetcherVersion = 3` with a freshly computed hash.

With this change, the last package in nixpkgs using `fetcherVersion = 1` is migrated (after #494402 lands). Fresh builds of `ocis.pnpmDeps` no longer hit the dead kopano URL.

The patch removes `kpop` from `services/idp/package.json` and `pnpm-lock.yaml`, and replaces the kpop theme import in `services/idp/src/App.jsx` with `@material-ui/core/styles`' stock `createTheme()`. The IDP sign-in page therefore renders with a default Material-UI v4 theme instead of the Kopano-branded one (functional but unstyled by the old CSS resets).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [x] Manually verified: ran \`ocis init\` + \`ocis server\`, reached the sign-in page at \`https://localhost:9200\`, logged in as a demo user.
- [ ] Ran [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) on this PR.
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513204
base-commit: e3c3adb2a263cfd49edfc4cd37ada8533e6f03e8
