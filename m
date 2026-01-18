From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 15:46:13 +0000
Message-ID: <479049.rc2702517374@nixpkgs.nixlore.dev>
In-Reply-To: <479049.rc2702424234@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev> <479049.rc2702424234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#discussion_r2702517374
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -200,12 +201,26 @@ let
> [...]
> +
>            allPython3Dependencies =
>              ps: lib.flatten (map (plugin: (plugin.python3Dependencies or (_: [ ])) ps) allPlugins);
>            python3Env = python3.withPackages allPython3Dependencies;
>  
> -          packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" allPlugins;
> +          partitionGrammars = lib.partition (
> +            p: (p.passthru.isTreesitterGrammar or false) || (p.passthru.isTreesitterQuery or false)

I, for one, would love to get rid of this line for something better in my neovim wrappers (now 2)

https://github.com/BirdeeHub/nix-wrapper-modules/blob/521bef75e6e8c3731ae7c2dfc513960101352041/wrapperModules/n/neovim/default-config.nix#L192-L193

https://github.com/BirdeeHub/nixCats-nvim/blob/742da085b07b845d7987d771694742e6432b10ef/builder/vim-pack-dir.nix#L28

So, something to tell these things apart without checking name is something I have been wanting for a while. Thank you!

Ill probably have to leave that check for a few months for backwards compat, but I really am excited to be rid of it
