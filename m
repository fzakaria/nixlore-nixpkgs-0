From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Fri, 26 Dec 2025 23:55:34 +0000
Message-ID: <474451.rc2648763999@nixpkgs.nixlore.dev>
In-Reply-To: <474451.rc2648737779@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.rc2648737779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2648763999
X-GitHub-Login: khaneliman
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

We just went through and cleaned up unnecessary dependencies on `nvim-treesitter`, we don't want to include it if we find out we don't really need it. It is confusing, though, because they have it listed as dependent and they have multiple locations in code where they try to use `nvim-treesitter` explicitly. 

1.  https://github.com/mistweaverco/kulala.nvim/blob/cd3eaa83b8d60533837202dede73238334d71832/lua/kulala/config/init.lua#L46C27-L46C27
2. https://github.com/mistweaverco/kulala.nvim/blob/cd3eaa83b8d60533837202dede73238334d71832/lua/kulala/config/init.lua#L91
3. https://github.com/mistweaverco/kulala.nvim/blob/cd3eaa83b8d60533837202dede73238334d71832/lua/cli/kulala_cli.lua#L15


If we're patching in the installation do we just remove the `nvim-treesitter` dependency? Since we're not actually using the plugin here anymore.
