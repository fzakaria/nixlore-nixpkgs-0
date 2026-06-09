From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 09 Jun 2026 19:29:23 +0000
Message-ID: <529920.rc3383303813@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3383303813
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/package.nix b/pkgs/by-name/pa/packer/package.nix
> @@ -31,6 +33,38 @@ buildGoModule rec {
> [...]
>  
> +  passthru =
> +    let
> +      pluginScope = callPackage ./plugins.nix { };
> +    in
> +    {
> +      plugins = lib.filterAttrs (_: lib.isDerivation) pluginScope;
> +      withPlugins = callPackage ./with-plugins.nix { packerPlugins = pluginScope; };

So that overrides are propagated. 
```suggestion
      withPlugins = callPackage ./with-plugins.nix { packerPlugins = pluginScope; packer = finalAttrs.finalPackage; };
```
