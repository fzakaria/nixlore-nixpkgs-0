From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mutastructura: init at 0.9.1
Date: Thu, 22 Oct 2026 13:46:31 +0000
Message-ID: <577391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577391
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `mutastructura`, a migration tool for relational database schemas written in GNU Guile, with transactional migrations and checksums recorded per migration.

Upstream: https://codeberg.org/jjba23/mutastructura

**Depends on the `guile-dbi` family** (`guile-dbi`, `guile-dbd-sqlite3`, `guile-dbd-mysql`, `guile-dbd-postgresql`), none of which are in nixpkgs yet.  This PR is a draft until those are merged.  The wrapper points `GUILE_DBD_PATH` at the plugins.

The command is the upstream shell wrapper, installed next to the Guile modules
it runs.  `makeWrapper` puts `bash`, `coreutils`, `util-linux` and `guile` on
`PATH` and the Guile load paths of the propagated inputs in
`GUILE_LOAD_PATH`, so `mutastructura --help` works out of the box.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#mutastructura` succeeds
  - `./result/bin/mutastructura --help` runs and prints the upstream usage text
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Draft: needs the `guile-dbi` family first.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577391
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
