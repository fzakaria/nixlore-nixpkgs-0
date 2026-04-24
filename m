From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: handle plugins without pname
Date: Fri, 24 Apr 2026 12:44:20 +0000
Message-ID: <512989.rc3137754373@nixpkgs.nixlore.dev>
In-Reply-To: <512989.rc3136630780@nixpkgs.nixlore.dev>
References: <512989@nixpkgs.nixlore.dev> <512989.rc3136630780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512989#discussion_r3137754373
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -218,7 +218,9 @@ let
>              paths = allGrammars;
>            };
>  
> -          allAndOptPluginNames = map (plugin: plugin.pname) (allPlugins ++ opt);
> +          allAndOptPluginNames = lib.filter (name: name != null) (
> +            map (plugin: plugin.pname or null) (allPlugins ++ opt)
> +          );

yeah, i agree. i'll keep it simple just to avoid regressing something else.
