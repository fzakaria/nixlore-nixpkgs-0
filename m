From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 00:09:07 +0000
Message-ID: <550592.rc3742040826@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3741750515@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3741750515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742040826
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/attica/default.nix b/pkgs/kde/frameworks/attica/default.nix
> @@ -1,4 +1,6 @@
> -{ mkKdeDerivation }:
> +{ mkKdeDerivation, lib }:
>  mkKdeDerivation {
>    pname = "attica";
> +
> +  meta.platforms = lib.platforms.unix;

I made it default only for framework packages. I dont think its worth it for rest of the kde scopes atm, seems like most of them would have to be either excluded from darwin or a more dedicated effort to fix them
