From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: don't warn on allowAliases == false
Date: Fri, 17 Apr 2026 16:08:45 +0000
Message-ID: <510907.rc3101671287@nixpkgs.nixlore.dev>
In-Reply-To: <510907.rc3100808849@nixpkgs.nixlore.dev>
References: <510907@nixpkgs.nixlore.dev> <510907.rc3100808849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510907#discussion_r3101671287
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2805,7 +2806,10 @@ assertNoAdditions {
>          callPackage ./nvim-treesitter-legacy/overrides.nix { } self super
>        );
>      in
> -    lib.warnOnInstantiate "nvim-treesitter-legacy is deprecated, please migrate to the new version. This will become an error in 26.11" drv;
> +    if config.allowAliases then
> +      lib.warnOnInstantiate "nvim-treesitter-legacy is deprecated, please migrate to the new version. This will become an error in 26.11" drv
> +    else
> +      drv;

We maintain ~2200 plugins, some of which have not been updated for a long time. But they still work. If we drop all dependents, that is almost equal to just removing a package.

I don't see a reason why we can't follow the standard deprecation procedure (warn -> error -> drop)
