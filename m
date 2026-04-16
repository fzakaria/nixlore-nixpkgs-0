From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove redundant patches and replaceVars
Date: Thu, 16 Apr 2026 14:40:06 +0000
Message-ID: <510565.rc3094034358@nixpkgs.nixlore.dev>
In-Reply-To: <510565.rc3093300582@nixpkgs.nixlore.dev>
References: <510565@nixpkgs.nixlore.dev> <510565.rc3093300582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510565#discussion_r3094034358
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1388,10 +1388,8 @@ assertNoAdditions {
> [...]
>  
>    gx-nvim = super.gx-nvim.overrideAttrs {
> -    patches = lib.optionals stdenv.hostPlatform.isLinux [
> -      (replaceVars ./patches/gx-nvim/fix-paths.patch {
> -        inherit xdg-utils;
> -      })
> +    runtimeDeps = [
> +      xdg-utils

I am just curious, you can keep it
