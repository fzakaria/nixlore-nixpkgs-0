From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.vim-dadbod-manager-ui: init at 0-unstable-2026-10-11
Date: Sun, 11 Oct 2026 15:54:26 +0000
Message-ID: <572865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572865
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds vimPlugins.vim-dadbod-manager-ui,Vimscript plugin that turns a

vim-dadbod-ui connection into a server → database → table tree, with per-database administration and backup sections on top of the drawer.

    upstream: https://github.com/sergioia-dev/vim-dadbod-manager-ui
    version: 0-unstable-2026-10-10 (upstream publishes no tags, so it is pinned to the commit the updater resolved)
    license: MIT

Two things are not plain vim-plugins-updater add output:

    overrides.nix adds dependencies = [ self.vim-dadbod ]. vim-dadbod supplies the db#url#* helpers and the adapters the plugin drives.
    vim-dadbod-ui is deliberately not a dependency. The drawer this plugin extends is vendored in-tree, and upstream states that a separate vim-dadbod-ui "must not be installed next to it" (README.md §Requirements,UPSTREAM.md). The override carries a comment saying so.

The override also sets doInstallCheck/vimCommandCheck = "DBManager", i.e. the same pattern as the neighbouring vim-dadbod-ui override, so the build asserts the plugin really defines :DBManager.

One incidental note: running the updateragainst current master also re-sorted two pre-existing vim-plugin-names entries that were out of the file's canonical order (filemarks.nvim and vim-textobj-xmlattr); the matching generated.nix blocks moved with them. Both entries are byte-identical, only relocated to the position the updater produces.
Things done

    Built on platform:
        x86_64-linux
        aarch64-linux
        aarch64-darwin
    Tested, as applicable:
        NixOS tests in nixos/tests. — no NixOS test applies to a Vim plugin.
        Package tests at passthru.tests. — none defined; the build instead runs the Neovim require check and a :DBManager command check (see Verification).
        Tests in lib/tests or pkgs/test for functions and "core" functionality. — not applicable.
    Ran nixpkgs-review on this PR. See nixpkgs-review usage. — not run: only a new attribute is added, so there are no existing dependents to rebuild.
    Tested basic functionality of all binary
    files, usually in ./result/bin/. — not applicable, a Vim plugin ships no binaries.
    Nixpkgs Release Notes
        Package update: when the change is major or breaking. — not applicable, new package.
    NixOS Release Notes
        Module addition: when adding a new NixOS module. — not applicable.
        Module update: when the change is significant. — not applicable.
    Fits CONTRIBUTING.md,
    pkgs/README.md, maintainers/README.md andother READMEs.
    Follows the automation/AI policy.

Verification

$ nix-build -A                                 
vimPlugins.vim-dadbod-manager-ui --no-out-link   
                                               
/nix/store/amfhf6cqd0zr6h9v25n24b09y19jwayf-vimp 
lugin-vim-dadbod-manager-ui-0-unstable-2026-10-1 
0                                                

The build runs both check hooks:

Running phase: vimCommandCheckHook             
Executing vimCommandCheckHook                  
Check whether the following modules can be     
imported: DBManager                              
:if exists(":DBManager") == 2                  
:  cquit 0                                     

Executing neovimRequireCheckHook               
Running module discovery in output             
directory...                                     
Discovered modules:                            
No valid Lua modules found; skipping check     

The plugin is pure Vimscript with no lua/ directory, so the Neovim require check has nothing to import and skips rather than being disabled with doCheck = false. nixfmt --check is clean on the changed overrides.nix.
AI disclosure

Separately from the commits: agentic AI assistance (Pi 0.86.1, driven by thedeepseek-flash model) was used to run vim-plugins-updater, to draft the overrides.nix entry, and to run the builds quoted above. Every commit in this PR carries an Assisted-by: Pi 0.86.1 (deepseek-flash) trailer. A person reviewed the diff and the verification output and is accountable for this contribution, per the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572865
base-commit: 181328e41611bd4c63e719a4b34d2bdd5d494f09
