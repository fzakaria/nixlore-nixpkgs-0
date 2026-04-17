From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: don't warn on allowAliases == false
Date: Fri, 17 Apr 2026 13:53:50 +0000
Message-ID: <510907.rc3100808849@nixpkgs.nixlore.dev>
In-Reply-To: <510907.patch.223b891d8769@nixpkgs.nixlore.dev>
References: <510907@nixpkgs.nixlore.dev> <510907.patch.223b891d8769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510907#discussion_r3100808849
X-GitHub-Login: SuperSandro2000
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

If allowAliases is false, the package should not exist at all and just be vanished.
