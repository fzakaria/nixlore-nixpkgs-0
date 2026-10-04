From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vimPlugins: add dadbod-grip-nvim, code-helper-nvim, carderne-pi-nvim, toggable-term-nvim
Date: Sun, 04 Oct 2026 04:11:32 +0000
Message-ID: <570050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570050
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   This adds four Neovim plugins to `vimPlugins` that were not packaged before.

   | new attribute | upstream | version | what it is |
   | --- | --- | --- | --- |
   | `dadbod-grip-nvim` |
 [joryeugene/dadbod-grip.nvim](https://github.com/joryeugene/dadbod-grip.nvim) | 3.11.0 |
 Turns database tables into editable Vim buffers: schema browsing, staged mutations, generated
 SQL, relationship navigation and cross-database federation. A companion to `vim-dadbod`. |
   | `carderne-pi-nvim` | [carderne/pi-nvim](https://github.com/carderne/pi-nvim) | 0.2.5 |
 Bridge between the [`pi`](https://github.com/badlogic/pi) coding agent and Neovim, so files,
 selections and prompts can be sent from the editor into a running `pi` session. |
   | `code-helper-nvim` |
 [sergioia-dev/code-helper-nvim](https://github.com/sergioia-dev/code-helper-nvim) |
 0-unstable-2026-10-04 | Small conversion helpers: base64 (standard and URL-safe), URL
 percent-encoding, and a URL-safe JWT secret generator. |
   | `toggable-term-nvim` |
 [sergioia-dev/toggable-term-nvim](https://github.com/sergioia-dev/toggable-term-nvim) |
 0-unstable-2026-10-04 | Focus-aware vertical, horizontal and floating terminal sidebars that
 cache their buffers, so toggling a terminal off — or merely losing focus — never kills the
 shell. |

   They are added because all four are upstream-maintained plugins with no `vimPlugins`
   entry, so they currently have to be installed from the repository by hand, and none of
   them needs a runtime dependency that nixpkgs cannot express.

   Two things here are not plain `vim-plugins-updater add` output:

   * **`carderne-pi-nvim` is added under an alias.** The plain `pi-nvim` name is already
     taken by a completely different, unrelated plugin
     ([`pablopunk/pi.nvim`](https://github.com/pablopunk/pi.nvim)), and existing attributes
     are not renamed, so the third CSV column of `vim-plugin-names` carries the alias.
   * **`dadbod-grip-nvim` needs an override in `overrides.nix`.** Its
     `lua/dadbod-grip/pickers/snacks.lua` and `lua/dadbod-grip/pickers/telescope.lua` are
     availability probes: they `require` the picker, and the caller falls back to a built-in
     picker when that `require` throws. With no picker in the closure the Neovim require
     check fails, so the override puts `snacks-nvim` and `telescope-nvim` into
     `checkInputs` — the same pattern already used for `codecompanion-nvim`, `aerial-nvim`
     and `advanced-git-search-nvim`. No runtime `dependencies` are added, and the modules
     are really loaded rather than skipped via `nvimSkipModules`.

   ## Things done

   - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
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
   - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
   - [x] Follows the [automation/AI policy].

   Notes on the boxes left unticked: only new attributes are added, so there are no reverse
   dependencies to review with `nixpkgs-review`, there are no `passthru.tests` or NixOS
   modules involved, and vim plugins ship no `./result/bin/*` binary. The plugins are
   exercised by the Neovim require check that runs as part of their build.

   ## Verification

   ```
   nix-build -A vimPlugins.dadbod-grip-nvim \
             -A vimPlugins.code-helper-nvim \
             -A vimPlugins.carderne-pi-nvim \
             -A vimPlugins.toggable-term-nvim
   ```

   All four build and pass `neovimRequireCheckHook`. The log for the plugin that needed an
   override confirms the `checkInputs` do what they are meant to, instead of hiding the
   modules:

   ```
   Attempting to require module: dadbod-grip.pickers.snacks
   :Successfully required module: dadbod-grip.pickers.snacks
   Attempting to require module: dadbod-grip.pickers.telescope
   :Successfully required module: dadbod-grip.pickers.telescope
   ```

   `overrides.nix` is unchanged by `nixfmt --check`.

   ## AI disclosure

   Per the [automation/AI policy], this contribution was produced with LLM assistance from
   **Pi 0.86.1** (`deepseek-flash`), and the commits carry an `Assisted-by:` trailer.

   The distribution and generated expressions come from `vim-plugins-updater`, which is
   standard community automation. LLM assistance was used for the three upstream `LICENSE`
   files, the `dadbod-grip-nvim` override, and the text of this description. Every line of
   the diff was reviewed by the submitter, who verified it by building each attribute,
   reading the require-check log output quoted above, and running the formatter — the
   submitter takes responsibility for the change and can answer questions about it.

   [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
   [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
   [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

   [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
   [automation/AI policy]:
 https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
   [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
   [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
   [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
   [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
   [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570050
base-commit: 575941f57ac6308dd39abef7803410b8c0d2a67b
