From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 13:44:56 +0000
Message-ID: <479690.patch.f2e9688d0d0e@nixpkgs.nixlore.dev>
In-Reply-To: <479690@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690/commits/f2e9688d0d0ed363a00348d684607c0f59e34e31
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely the updater wouldn't pick up the latest rocks.nvim version
(2.47), and keep the 2.45:

```
$ nix run /home/teto/nixpkgs#luarocks-packages-updater -- --debug DEBUG --no-commit update rocks.nvim
DEBUG: sys.platform='linux', git_executable='/nix/store/0xz0gjh8y5h4mixx3dm88bnjyq3rffyp-git-minimal-2.52.0/bin/git'
INFO: Start updating plugins
INFO: Loading package descriptions from maintainers/scripts/luarocks-packages.csv
DEBUG: Generating nix expression for rocks.nvim
DEBUG: running luarocks nix --maintainers=mrcjkb rocks.nvim
path is '/nix/store/rhlvl7kcrmifxhb0hn6sbals5y9131p6-v2.45.0.zip'
```

Turns out the updater asks for lua 5.2 compatible versions by default.
You can change the requested lua version in the csv file though so
that's what I've done for most neovim plugins.

- Added myself as mainainer to oil.nvim and lualine.nvim. Not looking
forward to it but it's nice to have people to ping and I actually use
those 2 plugins.
- pin teal-language-server: new versions require new dependencies
- pin jsregexp as per @khaneliman's advice
---
 maintainers/scripts/luarocks-packages.csv | 50 +++++++++++------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 4d9fc0f86023..24fd936a66ac 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -9,7 +9,7 @@ busted,,,,,,
 busted-htest,,,,,,mrcjkb
 cassowary,,,,,,alerque
 cldr,,,,,,alerque
-commons.nvim,,,,,,mrcjkb
+commons.nvim,,,,,5.1,mrcjkb
 compat53,,,,,,vcunat
 cosmo,,,,,,
 coxpcall,,,,1.17.0-1,,
@@ -19,19 +19,19 @@ datafile,,,,,,
 digestif,,,,,5.3,
 dkjson,,,,,,
 fennel,,,,,,misterio77
-fidget.nvim,,,,,,mrcjkb
+fidget.nvim,,,,,5.1,mrcjkb
 fifo,,,,,,
 fluent,,,,,,alerque
-funnyfiles.nvim,,,,,,mrcjkb
+funnyfiles.nvim,,,,,5.1,mrcjkb
 fzf-lua,,,,,,mrcjkb
 fzy,,,,,,mrcjkb
 gitsigns.nvim,,,,,5.1,
-grug-far.nvim,,,,,,teto
-haskell-tools.nvim,,,,,,mrcjkb
+grug-far.nvim,,,,,5.1,teto
+haskell-tools.nvim,,,,,5.1,mrcjkb
 http,,,,0.4-0,,vcunat
-image.nvim,,,,,,teto
+image.nvim,,,,,5.1,teto
 inspect,,,,,,
-jsregexp,,,,,,
+jsregexp,,,,0.0.7-2,,
 ldbus,,,https://luarocks.org/dev,,,
 ldoc,,,,,,
 lgi,,,,,,
@@ -48,7 +48,7 @@ lrexlib-gnu,,,,,,
 lrexlib-oniguruma,,,,,,junestepp
 lrexlib-pcre,,,,,,
 lrexlib-posix,,,,,,
-lsp-progress.nvim,,,,,,gepbird
+lsp-progress.nvim,,,,,5.1,gepbird
 lua-cjson,,,,,,
 lua-cmsgpack,,,,,,
 lua-curl,,,,,,
@@ -120,29 +120,29 @@ mimetypes,,,,,,
 mini.test,,,,,,
 moonscript,https://raw.githubusercontent.com/leafo/moonscript/master/moonscript-dev-1.rockspec,,,,,arobyn
 mpack,,,,,,
-neorg,,,,,,GaetanLepage
+neorg,,,,,5.1,GaetanLepage
 neorg-interim-ls,,,,,,
-neotest,,,,,,mrcjkb
+neotest,,,,,5.1,mrcjkb
 nlua,,,,,,teto
-nui.nvim,,,,,,mrcjkb
-nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.rockspec,,,,,
-nvim-nio,,,,,,mrcjkb
-nvim-web-devicons,,,,,,
-oil.nvim,,,,,,
-orgmode,,,,,,
-papis.nvim,,,,,,GaetanLepage
-pathlib.nvim,,,,,,
+nui.nvim,,,,,5.1,mrcjkb
+nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.rockspec,,,,5.1,
+nvim-nio,,,,,5.1,mrcjkb
+nvim-web-devicons,,,,,5.1,
+oil.nvim,,,,,5.1,
+orgmode,,,,,5.1,
+papis.nvim,,,,,5.1,GaetanLepage
+pathlib.nvim,,,,,5.1,
 penlight,,,,,,alerque
 plenary.nvim,https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec,,,,5.1,
 psl,,,,0.3,,
 rapidjson,,,,,,
 rest.nvim,,,,,5.1,teto
-rocks-config.nvim,,,,,,mrcjkb
-rocks-dev.nvim,,,,,,mrcjkb
-rocks-git.nvim,,,,,,mrcjkb
-rocks.nvim,,,,,,mrcjkb
-rtp.nvim,,,,,,mrcjkb
-rustaceanvim,,,,,,mrcjkb
+rocks-config.nvim,,,,,5.1,mrcjkb
+rocks-dev.nvim,,,,,5.1,mrcjkb
+rocks-git.nvim,,,,,5.1,mrcjkb
+rocks.nvim,,,,,5.1,mrcjkb
+rtp.nvim,,,,,5.1,mrcjkb
+rustaceanvim,,,,,5.1,mrcjkb
 say,,,,,,
 serpent,,,,,,lockejan
 sofa,,,,,,f4z3r
@@ -150,7 +150,7 @@ sqlite,,,,,,
 std._debug,,,,,,
 std.normalize,,,,,,
 stdlib,,,,41.2.2,,
-teal-language-server,,,,,,
+teal-language-server,,,,0.0.5-1,,
 telescope-manix,,,,,,
 telescope.nvim,,,,,5.1,
 tiktoken_core,,,,,,natsukium
