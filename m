From: "alikaansun" <alikaansun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.jupynvim: init at 0.4.4
Date: Sun, 09 Aug 2026 15:28:31 +0000
Message-ID: <550829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550829
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [jupynvim](https://github.com/sheng-tse/jupynvim) 0.4.4 (MIT): Jupyter notebook editing in Neovim, with cell execution against a live kernel and inline image output through the kitty graphics protocol. It reads and writes `.ipynb` natively rather than round-tripping through jupytext.

The plugin ships a Rust backend, `jupynvim-core`, which the Lua spawns and talks to over RPC. Upstream fetches a prebuilt binary from GitHub Releases on first use, which cannot work in a sandboxed build, so the backend is built from source here and the resolver in `lua/jupynvim/backend/connect.lua` is pointed at the store path with `--replace-fail`.

It is packaged under `non-generated/` rather than being added to `vim-plugin-names`, because the backend has to be built from the *same* `src` as the Lua — the two share an RPC protocol and must not drift apart. This follows the existing convention for plugins with native components (`blink-cmp`, `avante-nvim`, `sniprun`, `jupyter-api-nvim`), and `passthru.updateScript` handles updates in place of the generated-plugin updater.

Upstream's 25 Rust unit tests run in `checkPhase`, and all 26 Lua modules pass `neovimRequireCheckHook`, so no `nvimSkipModules` is needed.

### Automation disclosure

The package expression was written with the assist of Claude Code (Claude Opus 5); both commits carry `Assisted-by:` trailers. I reviewed the expression, built it locally on aarch64-darwin and x86_64-linux, and ran the plugin in my own configuration against a live Jupyter kernel before submitting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550829
base-commit: 00e96ac1d37de50924976283e40f8f78130a2a9f
