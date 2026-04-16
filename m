From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove redundant patches and replaceVars
Date: Thu, 16 Apr 2026 15:20:20 +0000
Message-ID: <510565.c4261234977@nixpkgs.nixlore.dev>
In-Reply-To: <510565@nixpkgs.nixlore.dev>
References: <510565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510565#issuecomment-4261234977
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was not done at the time because too much work (and risky to switch everything while introducing a new mechanism) but the endgoal was to avoid patching plugins (to respect upstream etc, see the PR).

I dont expect a big fallout for this, and even then patching is wrong: you cant change PATH anymore to test the plugin with a different executable. So I consider this a good change.

NB: To avoid relying on wrapping neovim, we could also propose 2 versions of the plugin, an unpatched one eg "gx-nvim" and "gx-nvim.worksOutOfTheBox" which for instance symlinks xdg-utils in /nix/store/xxxxxx-vimPlugins.gx-nvim/bin/ or adds a `plugin/nixpkgs.vim` that gets autoloaded and adds xdg-utils to vim.env.PATH. At least it would be a conscious decision.
