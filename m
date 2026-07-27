From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix licensing
Date: Mon, 27 Jul 2026 13:44:19 +0000
Message-ID: <546292.rc3657756078@nixpkgs.nixlore.dev>
In-Reply-To: <546292.rc3657396955@nixpkgs.nixlore.dev>
References: <546292@nixpkgs.nixlore.dev> <546292.rc3657396955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546292#discussion_r3657756078
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
> @@ -81,10 +81,12 @@ let
> [...]
>        description = "GNU multiple precision arithmetic library";
> -      license = with lib.licenses; [
> -        lgpl3Only
> -        gpl2Only
> -      ];
> +      license =
> +        with lib.licenses;
> +        OR [

> I'll preempt any questions about this line- despite that license lists are `OR`'d by default

I think they aren't?
IIRC, a license list `[ A B ]` means that some some parts are licensed under `A`, and some are licensed under `B`.
