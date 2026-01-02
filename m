From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 02 Jan 2026 16:09:22 +0000
Message-ID: <472119.rc2657987535@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2657603091@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2657603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2657987535
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
> @@ -0,0 +1,13 @@
> +{ vimUtils, fetchFromGitHub }:
> +vimUtils.buildVimPlugin {

Checking if the user has duplicated queries from the main and master branches is impossible because we symlinkJoin those. So the only solution would be to get rid of both old queries and parsers

Deleting one of those doesn't really make sense because, as you said

> That's not going to be guaranteed for future updates. The nvim-treesitter-legacy queries are frozen, the parsers aren't.
