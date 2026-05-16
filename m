From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [Backport release-25.11] shellhub-agent: 0.21.5 -> 0.24.2
Date: Sat, 16 May 2026 02:05:33 +0000
Message-ID: <520691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520691
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #516966 to `release-25.11`.

Brings `shellhub-agent` on `release-25.11` from 0.21.5 to 0.24.2, which
includes the upstream fixes for two cross-tenant IDOR vulnerabilities
in the ShellHub API.

## Security

Fixes #520491 — CVE-2026-44424 (CVSS 6.5 MEDIUM)
  Cross-tenant IDOR in `GET /api/devices/:uid` allows any authenticated
  user (JWT or API Key) to read device metadata from any namespace.
  Upstream advisory: GHSA-j72x-xfwg-783f.

Fixes #520493 — CVE-2026-44426 (CVSS 6.5 MEDIUM)
  Cross-tenant IDOR in `GET /api/namespaces/:tenant` via API Key
  bypasses the membership check and exposes member lists, settings,
  and device counts of any tenant.
  Upstream advisory: GHSA-vwx9-7qcf-gg7f.

Both are fixed upstream in 0.24.2.

## Backport contents

Squashed backport of the following commits from `master`:

- e1e9f3332fc4 shellhub-agent: 0.21.5 -> 0.22.0
- fe3ce400f027 shellhub-agent: 0.22.0 -> 0.24.0
- 8ec2fb028177 shellhub-agent: 0.24.0 -> 0.24.1
- 7d7f5df897e8 shellhub-agent: 0.24.1 -> 0.21.7 (upstream revert)
- fda800727186 shellhub-agent: 0.21.7 -> 0.24.2

The `buildGoModule rec` → `buildGoModule (finalAttrs: …)` migration
that landed on `master` outside the backport scope was intentionally
left out. Net diff vs. `release-25.11` is 3 lines (version, src hash,
vendorHash).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests` (`tests.version` via `testers.testVersion` passed in checkPhase).
- [x] Tested basic functionality: `agent --version` reports `v0.24.2`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

cc @NixOS/security

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520691
base-commit: 1b1dba8f8f45535b0dd09303bdd2eefd51c59c76
