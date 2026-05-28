From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 08:10:15 +0000
Message-ID: <524984.c4561987313@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561987313
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also its probably pretty unlikely the perchunpak uses all 43 or however many plugins...

That is true, I only use `vim-zellij-navigator`, but plugins are just WASM files. I don't see how they could break

> Plus hydra would probably built it if it was exposed in the package set.

True, if we make a separate repository in `nix-community`, Hydra would build them anyway

> On that note, I think a helper function of sorts would be helpful here. It could reduce much of the boilerplate. I don't think every plugin here needs its own file.

Yes, most of the plugins are very similar, with the only difference in `pname`, `version`, `src`, `cargoHash`, and `meta` (=the entire file). Not that much code is reused, and it already lives in a separate file

https://github.com/PerchunPak/nixpkgs/blob/dc1bf243519c3939314a34197f20f0687ed5cba5/pkgs/by-name/ze/zellij/plugins/rust/default.nix#L10-L18
(+ `meta.maintainers` in another file)

Instead of a per-plugin updater script, I can write a single bash script that just does a for loop, though.

> I think we should either add them all here, or selectively add them

I have removed all plugins that have fewer than 40 stars or Cargo.lock; now this PR only adds 18 plugins. Unless someone asks me to package a plugin, I won't add it.

CSV with stars per repository
```csv
repo,stars
KiryuuLight/zellij-attention,36
fresh2dev/zellij-autolock,148
yaroslavborbat/zellij-bookmarks,41
ndavd/zellij-cb,44
laperlej/zellij-choose-tree,46
ivoronin/zellij-tab-bar-indexed,14
h1romas4/zellij-datetime,50
JoseMM2002/zellij-favs,23
karimould/zellij-forgot,235
chardskarth/zellij-getmode,0
vdbulcke/ghost,63
imsnif/grab,23
Nacho114/harpoon,198
longhongc/zellij-history-selector,8
nim65s/jbz,45
blank2121/zellij-jump-list,25
sgtrusty/zellij-layoutswitch,3
imsnif/monocle,189
leakec/multitask,146
vimkim/zellij-new-tab-next-to-current,3
AlexZasorin/zellij-newtab-plus,13
0xble/zellij-notepad,9
sharph/zellij-nvim-nav-plugin,12
shihanng/zellij-pane-picker,26
yaroslavborbat/zellij-playbooks,18
dbachelder/zellij-qr-share,9
rvcas/room,279
atani/zellij-send-keys,18
laperlej/zellij-sessionizer,83
mostafaqanbaryan/zellij-switch,48
ivoronin/zellij-tab-bar-indexed,14
cfal/zellij-vertical-tabs,47
hiasr/vim-zellij-navigator,173
pirafrank/zellij-what-time,14
vdbulcke/zellij-workspace,36
sharph/zellij-worktree,4
ishefi/zellaude,59
dam4rus/zellijira,3
dj95/zj-docker,42
dam4rus/zj-git-branch,8
olekspickle/zj-hooker,0
dj95/zjstatus,972
FuriouZz/zjpane,14
dj95/zjstatus,972
b0o/zjstatus-hints,72
WingsZeng/zjswitcher,14
liam-mackie/zsm,35
```
