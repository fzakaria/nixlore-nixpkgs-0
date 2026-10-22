From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] araneola: init at 0.0.1
Date: Thu, 22 Oct 2026 13:46:11 +0000
Message-ID: <577384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577384
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `araneola`, a web crawler and sitemap generator written in GNU Guile that writes a static copy of a site together with its sitemap.

Upstream: https://codeberg.org/jjba23/araneola

**Depends on `guile-scriba`, which is not in nixpkgs yet**: see the `guile-scriba: init at 0.4.1` PR.  This PR is a draft until that one is merged.

The command is the upstream shell wrapper, installed next to the Guile modules
it runs.  `makeWrapper` puts `bash`, `coreutils`, `util-linux` and `guile` on
`PATH` and the Guile load paths of the propagated inputs in
`GUILE_LOAD_PATH`, so `araneola --help` works out of the box.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#araneola` succeeds
  - `./result/bin/araneola --help` runs and prints the upstream usage text
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Draft: needs the `guile-scriba` package first.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577384
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
