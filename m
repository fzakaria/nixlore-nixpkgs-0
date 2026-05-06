From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Wed, 06 May 2026 14:25:39 +0000
Message-ID: <516929.rc3196204333@nixpkgs.nixlore.dev>
In-Reply-To: <516929.rc3194412253@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev> <516929.rc3194412253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#discussion_r3196204333
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

`buildQueries` links from `src`, not the final `nvim-treesitter` derivation. `postPatch` only changes the final `nvim-treesitter` derivation and not `src`.

it might be better to link from `${self.nvim-treesitter}` directly instead, but i haven't tested whether this change would have other implications. we can probably do this in a future pr
