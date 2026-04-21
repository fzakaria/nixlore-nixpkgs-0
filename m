From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: check for pnames when asserting if two treesitters are installed
Date: Tue, 21 Apr 2026 14:16:09 +0000
Message-ID: <512097.rc3118080304@nixpkgs.nixlore.dev>
In-Reply-To: <512097.patch.1a9bbc066fd6@nixpkgs.nixlore.dev>
References: <512097@nixpkgs.nixlore.dev> <512097.patch.1a9bbc066fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512097#discussion_r3118080304
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -218,6 +218,8 @@ let
>              paths = allGrammars;
>            };
>  
> +          allAndOptPluginNames = map (plugin: plugin.pname) (allPlugins ++ opt);

If someone can think of a better variable (or PR) name, please let me know. `allPlugins` only includes `start` + dependencies of `start` and `opt`, but it does not include `opt` itself.
