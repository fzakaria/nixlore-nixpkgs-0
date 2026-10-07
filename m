From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlnavigator: 0.6.3 -> 0.8.20
Date: Wed, 07 Oct 2026 12:47:55 +0000
Message-ID: <571307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571307
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bscan/PerlNavigator/blob/v0.8.20/CHANGELOG.md

Upstream now builds the server with webpack and `bin` points at `server/dist/serverMain.js`, so `npmBuildScript` changes from `compile` to `package`; with `compile` the package builds but the wrapper points at a file that does not exist.

`server/package.json` gained `typescript` as a dev dependency, which made the output grow from 6 to 76 MiB. It is only needed at build time, so `postInstall` removes it (and `@types`) from the installed `server/node_modules`; the output is 10 MiB.

Tested on x86_64-linux, by hand in Vim (yegappan/lsp) on a two-file Perl project, comparing with 0.6.3:

- the syntax error is reported as a diagnostic
- hover on a sub from another module shows `(subroutine) Mi::saluda`
- go to definition opens the module, the same as 0.6.3

One behaviour difference found with a scripted LSP client: with `use lib '.'` (a relative `@INC` entry) 0.8.20 does not resolve definitions in other files, while 0.6.3 did. With an absolute path such as `use lib "$FindBin::Bin/lib"` both versions agree. The server published on npm (`perlnavigator-server` 0.8.20) behaves the same, so it is upstream behaviour and not the packaging.

I do not write Perl myself; I am sending this because the package has no maintainer and its last version bump was in 2023. I used Claude Code (claude-opus-5-5) to adapt the build, write the LSP test client and this description; I reviewed the diff and did the Vim testing myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571307
base-commit: f5fce10d0ebd5aede300ec7303f01310d00bbe86
