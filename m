From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: tunnel improvements
Date: Tue, 18 Nov 2025 22:03:35 +0000
Message-ID: <445820.rc2539762306@nixpkgs.nixlore.dev>
In-Reply-To: <445820.patch.88c482461755@nixpkgs.nixlore.dev>
References: <445820@nixpkgs.nixlore.dev> <445820.patch.88c482461755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445820#discussion_r2539762306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -250,14 +246,20 @@ let
> [...]
>            ++ (optionals (tun ? inPort) (optionalNullInt "inport" tun.inPort))
> -          ++ (optionals (tun ? accessList) (optionalEmptyList "accesslist" tun.accessList));
> +          ++ (optionals (tun ? accessList) (optionalEmptyList "accesslist" tun.accessList))
> +          ++ (optionals (tun ? inbound.length) (optionalNullInt "inbound.length" tun.inbound.length))
> +          ++ (optionals (tun ? inbound.quantity) (optionalNullInt "inbound.quantity" tun.inbound.quantity))
> +          ++ (optionals (tun ? outbound.length) (optionalNullInt "outbound.length" tun.outbound.length))
> +          ++ (optionals (tun ? outbound.quantity) (optionalNullInt "outbound.quantity" tun.outbound.quantity))
> +          ++ (optionals (tun ? crypto.tagsToSend) (

FYI: the () souroundin optionals here are optional
