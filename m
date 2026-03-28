From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keycloak-config-cli: move to top-level package
Date: Sat, 28 Mar 2026 20:17:36 +0000
Message-ID: <504480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504480
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`keycloak-config-cli` was previously nested under `pkgs.keycloak.plugins`, which made it:
- Invisible on [search.nixos.org](https://search.nixos.org)
- Unusable as a standalone tool via `nix profile install` or `environment.systemPackages`
- Incorrectly categorised alongside Keycloak *server-side* JAR plugins

`keycloak-config-cli` is a **standalone CLI tool** (Spring Boot fat JAR) that manages Keycloak realm configuration from YAML/JSON files — it is not a Keycloak server plugin.

## Changes

- Move `pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix` → `pkgs/by-name/ke/keycloak-config-cli/package.nix` (top-level `by-name` entry)
- Remove entry from `pkgs/by-name/ke/keycloak/all-plugins.nix`
- Add `makeWrapper` to expose a proper `keycloak-config-cli` executable (wraps `java -jar`)
- Add `meta.mainProgram = "keycloak-config-cli"`
- Add `meta.platforms` (inherited from `jre_headless`)
- Add `passthru.updateScript = nix-update-script { }` for automated updates

## Checklist

- [x] package path fits guidelines (`pkgs/by-name/ke/keycloak-config-cli/package.nix`)
- [x] package name fits guidelines
- [x] package version fits guidelines (`6.4.0`)
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license (Apache-2.0)
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set (existing: `jefferyoo`, `anish`)
- [x] `meta.mainProgram` is set (`"keycloak-config-cli"`)
- [x] `nix-instantiate --eval -A keycloak-config-cli.name` evaluates cleanly

## Notes for reviewers

The existing `keycloak.plugins` passthru still works for all remaining server plugins. `keycloak-config-cli` was the only entry that didn't belong there — it has no interaction with the Keycloak server's provider mechanism at all.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504480
base-commit: c782ad750b7aa3df6ba56d8138b61aef80c624ea
