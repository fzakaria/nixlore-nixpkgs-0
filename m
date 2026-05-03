From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 06:15:56 +0000
Message-ID: <516017.rc3177714525@nixpkgs.nixlore.dev>
In-Reply-To: <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3177714525
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -164,8 +146,19 @@ stdenvUsed.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> -  # https://github.com/NixOS/nixpkgs/issues/294751
> -  enableParallelBuilding = false;
> +  preBuild =
> +    let
> +      lua548 = fetchurl {

We can also use `lua5_4` from nixpkgs right?
