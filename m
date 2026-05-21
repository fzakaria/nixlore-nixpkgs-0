From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] geneweb: init 7.1.0-beta2
Date: Thu, 21 May 2026 18:32:39 +0000
Message-ID: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

[GeneWeb](https://geneweb.org) ([github](https://github.com/geneweb/geneweb)) is open source genealogy software with a web interface, written in OCaml. This PR adds the server, its missing OCaml dependencies and a NixOS module.

**Packages**

- **geneweb** (`pkgs/servers/geneweb`) — the server, exposed at top level. Builds `gwd` (the web daemon, `mainProgram`) plus 13 companion CLI tools (`gwc`, `gwu`, `gwb2ged`, `ged2gwb`, `consang`, `gwfixbase`, `gwsetup`, `connex`, `gwdiff`, `gwgc`, `gwrobot`, `update_nldb`, `cache_files`). GPL-2.0-only

**OCaml libraries** (`pkgs/development/ocaml-modules/`, registered in `ocaml-packages.nix`):

- **not-ocamlfind** 0.14 — stub `ocamlfind` to build camlp5 without a findlib dependency; build-time only. BSD-2
- **calendars** 2.0.0 — calendar conversions (Gregorian, Julian, French Republican, Hebrew). ISC
- **unidecode** 0.5.0 — Unicode transliteration. LGPL-2.1-only

**NixOS module** — **services.geneweb** (`nixos/modules/services/web-apps/geneweb.nix`):

- Systemd service for `gwd` with extended hardening (`ProtectSystem=strict`, `ProtectProc=invisible`, empty `CapabilityBoundingSet`, restricted address families/namespaces/syscalls, etc.); `CAP_NET_BIND_SERVICE` is granted only when `port < 1024`.
- Declarative, **idempotent** database creation via `gwc` (a `geneweb-init` oneshot unit) — an existing base is never modified; bases can be empty or imported from a `.gw` file.
- Secrets via systemd `LoadCredential` (`wizardPasswordFile` / `friendPasswordFile`), so passwords never enter the Nix store. Note: `gwd` only accepts these on its command line, so they remain visible in the process list (documented in the option).
- `openFirewall` option.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: provided `nix path-info -S` before/after: n/a
- Tested, as applicable:
  - [x] NixOS test in `nixos/tests/geneweb.nix` (server up, both declarative bases served, firewall port open, credentials passed to `gwd`, init idempotent across restart).
  - [x] Package tests at `passthru.tests` (`nixosTests.geneweb`).
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR — to be run with `nixpkgs-review pr <num>` once the PR is open. Instead, built all changed attributes directly: `geneweb` (which pulls its new OCaml deps `not-ocamlfind`, `calendars`, `unidecode`) and `nixosTests.geneweb`. These are brand-new packages with no reverse dependencies, so the rebuild set is exactly those attributes.
- [x] Tested basic functionality of all binary files in `./result/bin/`: the 14 installed binaries each return successfully on `--help`.
- Nixpkgs Release Notes
  - [ ] Package update (major or breaking change).
- NixOS Release Notes
  - [x] Module addition — new NixOS module.
  - [ ] Module update.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522751
base-commit: a52cd4a6abb542ebbf048cf5a28734273da5ef88
