From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 02 Jan 2026 15:23:05 +0000
Message-ID: <472119.rc2657899182@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2657603091@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2657603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2657899182
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
> @@ -0,0 +1,13 @@
> +{ vimUtils, fetchFromGitHub }:
> +vimUtils.buildVimPlugin {

The queries and parsers are now decoupled. What if someone wants to install the parsers and queries without nvim-treesitter?

> the parsers should still be compatible, as we used the list of those from main branch long before release

You mean the `main` parsers should still be compatible with the nvim-treesitter-legacy queries?
That's not going to be guaranteed for future updates. The nvim-treesitter-legacy queries are frozen, the parsers aren't.
