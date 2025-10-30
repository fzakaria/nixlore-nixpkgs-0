From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: include only fallback themes from settings
Date: Thu, 30 Oct 2025 06:42:56 +0000
Message-ID: <456711.rc2476601863@nixpkgs.nixlore.dev>
In-Reply-To: <456711.patch.5ae966b9dcdf@nixpkgs.nixlore.dev>
References: <456711@nixpkgs.nixlore.dev> <456711.patch.5ae966b9dcdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456711#discussion_r2476601863
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -44,8 +45,16 @@ makeSetupHook {
> [...]
>    substitutions = {
> -    fallbackXdgDirs = "${lib.optionalString includeSettings "${targetPackages.cosmic-settings}/share:"}${targetPackages.cosmic-icons}/share";
> -
> +    fallbackXdgDirs =
> +      let
> +        fallbackThemes = runCommand "cosmic-fallback-themes" { } ''
> +          mkdir -p $out/share/cosmic
> +          cp -r ${targetPackages.cosmic-settings}/share/cosmic/* $out/share/cosmic

Why not symlink to save disk space?
