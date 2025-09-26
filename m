From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Fri, 26 Sep 2025 22:23:18 +0000
Message-ID: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're hitting some changes upstream. I've gotten the package to actually build, but we're getting an error when running the binary. Any help would be appreciated!

Relevant error:
```
node:internal/modules/cjs/loader:1210
  throw err;
  ^

Error: Cannot find module '@embedded_assets/fish_files/exec.fish'
Require stack:
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/virtual-fs.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/exec.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/process-env.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/env-manager.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/translation.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/document.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/symbol.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/set.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/barrel.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/node-types.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/tree-sitter.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/code-actions/quick-fixes.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/code-actions/code-action-handler.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/command.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/config.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/commander-cli-subcommands.js
- /nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/cli.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1207:15)
    at Module._load (node:internal/modules/cjs/loader:1038:27)
    at Module.require (node:internal/modules/cjs/loader:1289:19)
    at require (node:internal/modules/helpers:182:18)
    at Object.<anonymous> (/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/virtual-fs.js:45:27)
    at Module._compile (node:internal/modules/cjs/loader:1521:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1623:10)
    at Module.load (node:internal/modules/cjs/loader:1266:32)
    at Module._load (node:internal/modules/cjs/loader:1091:12)
    at Module.require (node:internal/modules/cjs/loader:1289:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/virtual-fs.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/exec.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/process-env.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/env-manager.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/translation.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/document.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/symbol.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/set.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/parsing/barrel.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/node-types.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/tree-sitter.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/code-actions/quick-fixes.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/code-actions/code-action-handler.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/command.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/config.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/utils/commander-cli-subcommands.js',
    '/nix/store/gld7i90szb9l2rizh3zmfq4fks4frmkm-fish-lsp-1.0.11/share/fish-lsp/out/cli.js'
  ]
}
```
I had to pin to nodejs_20 to get as far as I did, since node 22 and above give us this error:
```
SyntaxError: The requested module 'fs-extra' does not provide an export named 'copySync'
       >     at ModuleJob._instantiate (node:internal/modules/esm/module_job:228:21)
       >     at async ModuleJob.run (node:internal/modules/esm/module_job:337:5)
       >     at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:651:26)
       >     at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:117:5)
```
I also think the `postPatch` is now unnecessary - the `bin/fish-lsp` file seems to be removed from the repo. I don't want to remove it yet, though, until I can get the binary actually functioning.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446470
base-commit: fe1c24e30123ed64b0767d56af25343a60d55b36
