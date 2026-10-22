From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-hygguile: init at 2.7.3
Date: Thu, 22 Oct 2026 14:32:56 +0000
Message-ID: <577404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577404
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-hygguile`, a library for building web user interfaces in GNU Guile
from SXML and Olive CSS: components whose names mirror their HTML counterparts
(`button`, `code`, `disclosure`, `select`, …), with the CSS and JavaScript they
need embedded in the package.

Upstream: https://codeberg.org/jjba23/hygguile

**Depends on `guile-uuid`, which is not in nixpkgs yet**: see the
`guile-uuid: init at 0.9.1` PR (#577375).  Two components (`code` and
`disclosure`) call `generate-string-uuid` to mint element ids, so the package
propagates it.  This PR is a draft until that one is merged.

## Things done

- Built on platform: x86_64-linux (`nix build .#guile-hygguile` on this branch,
  with guile-uuid from #577375 in the tree)
- [x] Tested, as applicable:
  - `nix build .#guile-hygguile` succeeds and the package import check
    (`use-modules (hygguile hygguile)`) passes
  - all 30+ modules under `hygguile/` are compiled and installed
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Draft: needs the `guile-uuid` package (#577375) first.

---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577404
base-commit: 974e2502e5d32828f9266d2dc88e1d1b048478c1
