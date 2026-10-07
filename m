From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Wed, 07 Oct 2026 20:51:34 +0000
Message-ID: <571498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/typescript-language-server/typescript-language-server/releases/tag/v6.0.2
Diff: https://github.com/typescript-language-server/typescript-language-server/compare/v5.3.0...v6.0.2

Upstream moved from yarn to pnpm in 6.0.0, so the package now uses `fetchPnpmDeps` with `pnpmConfigHook` and `pnpmBuildHook`. Two things to note:

- It uses `pnpm_12` (upstream declares `pnpm@12.8.2`). The first version of this PR was for 6.0.1 and needed `pnpm_11`, because pnpm 12.9 rejected that lockfile with `ERR_PNPM_OUTDATED_LOCKFILE`. The 6.0.2 lockfile is in sync with `package.json` and pnpm 12.9 accepts it.
- Only `lib/cli.mjs` is installed, in `$out/lib`. The build is a single bundle and, since 6.0.2 (typescript-language-server/typescript-language-server#1142, by @MarcelCoding), `cli.mjs` no longer reads `../package.json` for its version. `node_modules` (already empty in the 5.3.0 package) is gone.

6.0.0 requires Node.js >= 22.22.2; `nodejs` is 24. The fallback `tsserver` is still `typescript_5`, as before.

Tested on x86_64-linux, with 6.0.2.

By hand, in Vim with the yegappan/lsp client on a TypeScript file:

- Diagnostics: the type error I put in the file is reported (a string assigned to a `number`).
- Completion offers the string methods after `s.`.

Scripted:

- Built `typescript-language-server` (with `versionCheckHook`) and `typescript-language-server.tests.version`.
- Sent `initialize`, `didOpen`, `completion`, `hover`, `definition` and `shutdown` over stdio: diagnostics, completion items, the function signature and the definition location come back as expected, and the server exits with 0.

I used Claude Code (claude-opus-5-5) to rewrite the package for pnpm, run the scripted tests and write this description; I reviewed the diff and did the tests listed as by hand.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571498
base-commit: dcbbab0059fe9f9ffcd3001118f2ebafc4b7c7cd
