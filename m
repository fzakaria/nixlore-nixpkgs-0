From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: handle plugins without pname
Date: Fri, 24 Apr 2026 09:07:12 +0000
Message-ID: <512989.rc3136630780@nixpkgs.nixlore.dev>
In-Reply-To: <512989.patch.c552f3dd37a5@nixpkgs.nixlore.dev>
References: <512989@nixpkgs.nixlore.dev> <512989.patch.c552f3dd37a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512989#discussion_r3136630780
X-GitHub-Login: PerchunPak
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

There is no real harm in keeping nulls inside the list, so this way we avoid another iteration, and the code is a bit simpler

```suggestion
          allAndOptPluginNames = allAndOptPluginNames = map (plugin: plugin.pname or null) (allPlugins ++ opt);
```

(I am fine with and without this suggestion)
