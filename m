From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Mon, 31 Aug 2026 10:18:14 +0000
Message-ID: <557740.rc3893549156@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3893110637@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3893110637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3893549156
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -68,10 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/bragefuglseth/keypunch/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "keypunch";
> -    maintainers = with lib.maintainers; [
> -      tomasajt
> -      getchoo
> -    ];
> +    maintainers = with lib.maintainers; [ tomasajt ];

> Removing a maintainer shall not be considered a cleanup!

It's not removing them from the maintainer-list. The package is maintained by the `gnome-circle` team which getchoo is part of.

https://github.com/NixOS/nixpkgs/blob/de06010a6da5a03fe33c5e1a0246495299a9f472/pkgs/by-name/ke/keypunch/package.nix#L71

https://github.com/NixOS/nixpkgs/blob/6fe860ea42032e073af3acd18e371d98df9e6b44/maintainers/team-list.nix#L327-L335

It's just removing the duplicate entry in the package, hence "cleanup". `kepunch.meta.maintainers` evaluates to the same list as before. This is basically just a follow-up to #364181 where getchoo also "removed" themself from the direct maintainer list of touched packages in favor of being listed as a member in the `gnome-circle` team.
