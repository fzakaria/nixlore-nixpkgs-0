From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stardust-xr-*: <many> -> 0.51.1 & various improvements
Date: Sun, 05 Jul 2026 09:31:58 +0000
Message-ID: <457027.rc3524630599@nixpkgs.nixlore.dev>
In-Reply-To: <457027.patch.a625f44f426a@nixpkgs.nixlore.dev>
References: <457027@nixpkgs.nixlore.dev> <457027.patch.a625f44f426a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457027#discussion_r3524630599
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
> @@ -58,10 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      license = lib.licenses.gpl2Plus;
>      mainProgram = "stardust-xr-server";
> -    maintainers = with lib.maintainers; [
> -      pandapip1
> -      technobaboo
> -    ];
> -    platforms = lib.platforms.linux;
> +    maintainers = lib.teams.stardust-xr.members;

This applies to all packages:

You may use `meta.teams` instead here.


```suggestion
    teams = lib.teams.stardust-xr;
```
