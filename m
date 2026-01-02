From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 02 Jan 2026 16:17:42 +0000
Message-ID: <472119.rc2658001297@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2657603091@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2657603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2658001297
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
> @@ -0,0 +1,13 @@
> +{ vimUtils, fetchFromGitHub }:
> +vimUtils.buildVimPlugin {

> So the only solution would be to get rid of both old queries and parsers

That's what I'm proposing (and yes, it's fine if we do this in a follow-up PR).

The only reason configs are breaking is because plugins rely on the old module API, which is Lua and should have no compatibility issues with the new queries or parsers (unless, the capture names for indents, etc. change, which I think is unlikely to happen anytime soon).

Long term, we should aim to fix upstream plugins that depend on nvim-treesitter-legacy to depend on [treesitter-modules.nvim](https://github.com/MeanderingProgrammer/treesitter-modules.nvim) instead.
