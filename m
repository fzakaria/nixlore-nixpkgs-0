From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dbtui: init at 0.5.0
Date: Thu, 08 Oct 2026 05:04:55 +0000
Message-ID: <571612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571612
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Adds a new package for `dbtui`, a terminal database
 client (TUI) with Vim-style
   navigation, supporting PostgreSQL, MySQL, SQL Server
 and Oracle. It provides a
   query editor, schema explorer, editable result grids,
 multiple tabs and
   connections, and encrypted storage of saved
 connections.

   https://github.com/Di3go0-0/dbtui

   ### Note on `Cargo.lock`

   Upstream gitignores `Cargo.lock`, so the `v0.5.0`
 release tarball contains none.
   A lock file generated from the `v0.5.0` `Cargo.toml`
 is committed next to
   `package.nix` and copied into the source tree before
 vendoring, following the
   precedent of other `pkgs/by-name` packages that ship
 their own lock file.

   ### Dependency notes

   The project's own flake lists `libaio`, `libX11`,
 `libxcb`, `wayland` and
   `libxkbcommon`, but none of these are needed:

   - No crate in the dependency graph uses X11 or
 Wayland.
   - `libaio` appears only in ODPI-C's documentation, as
 a runtime prerequisite of
     the *Oracle Instant Client* — not in any build
 script.
   - `objdump -p result/bin/dbtui` shows the binary
 links only OpenSSL
     (plus libc/libm/libgcc).

   ## Things done

   - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
     - [ ] aarch64-darwin
   - Tested, as applicable:
     - [ ] [NixOS tests] in [nixos/tests].
     - [ ] [Package tests] at `passthru.tests`.
     - [ ] Tests in [lib/tests] or [pkgs/test] for
 functions and "core" functionality.
   - [ ] Ran `nixpkgs-review` on this PR. See
 [nixpkgs-review usage].
   - [x] Tested basic functionality of all binary files,
 usually in `./result/bin/`.
     - `result/bin/dbtui --version` prints `dbtui
 0.5.0`. The TUI itself was not
       driven against a live database server.
   - Nixpkgs Release Notes
     - [ ] Package update: when the change is major or
 breaking.
   - NixOS Release Notes
     - [ ] Module addition: when adding a new NixOS
 module.
     - [ ] Module update: when the change is
 significant.
   - [x] Fits [CONTRIBUTING.md], [pkgs/README.md],
 [maintainers/README.md] and other READMEs.
   - [x] Follows the [automation/AI policy].

   ### Platform caveat

   Only x86_64-linux was built and tested.
 `meta.platforms` is set to
   `lib.platforms.unix` because the vendored ODPI-C
 upstream documents support for
   Linux and macOS; the Darwin builds are untested, so
 the
   `aarch64-darwin` box above is left unchecked.

   ### Verification performed

   - `nix-build -A dbtui` — builds successfully; the
 crate's own suite runs and
     passes (**309 passed, 0 failed, 3 ignored**).
   - `nixfmt --check` clean; `nix-build
 lib/tests/maintainers.nix` passes.
   - `nixpkgs-vet --base <upstream/master> .` reports
 *Validated successfully*.

   ## Disclosure

   The initial derivation was drafted with LLM
 assistance (Pi 0.86.1,
   deepseek-flash) and then reviewed, built and verified
 by me before submission.
   This is recorded in the `Assisted-by:` trailer of
 both commits.

   [NixOS tests]:
 https://nixos.org/manual/nixos/unstable/index.html#sec-
 nixos-tests
   [Package tests]:
 https://github.com/NixOS/nixpkgs/blob/master/pkgs/READM
 E.md#package-tests
   [nixpkgs-review usage]:
 https://github.com/Mic92/nixpkgs-review#usage
   [CONTRIBUTING.md]:
 https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTI
 NG.md
   [automation/AI policy]:
 https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTI
 NG.md#automationai-policy
   [lib/tests]:
 https://github.com/NixOS/nixpkgs/blob/master/lib/tests
   [maintainers/README.md]:
 https://github.com/NixOS/nixpkgs/blob/master/maintainer
 s/README.md
   [nixos/tests]:
 https://github.com/NixOS/nixpkgs/blob/master/nixos/test
 s
   [pkgs/README.md]:
 https://github.com/NixOS/nixpkgs/blob/master/pkgs/READM
 E.md
   [pkgs/test]:
 https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571612
base-commit: d31d932de4d550d6c81ceca803af4cee8d04d5e8
