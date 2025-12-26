From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Fri, 26 Dec 2025 23:00:36 +0000
Message-ID: <474451.rc2648737779@nixpkgs.nixlore.dev>
In-Reply-To: <474451.patch.4253df72399f@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.patch.4253df72399f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2648737779
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1558,21 +1559,37 @@ assertNoAdditions {
> [...]
> +          location = "lua/tree-sitter";
> +          generate = false;
> +        }
> +      );
> +    in
> +    {
> +      dependencies = with self; [
> +        nvim-treesitter

Looking at the kulala.nvim codebase, I don't think it actually depends on nvim-treesitter. It will just log a warning message if it is not installed, because it (falsly) assumes you need nvim-treesitter for http syntax highlighting.
