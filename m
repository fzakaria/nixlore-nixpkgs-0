From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix musl
Date: Tue, 27 Jan 2026 12:00:11 +0000
Message-ID: <484076.rc2731675937@nixpkgs.nixlore.dev>
In-Reply-To: <484076.rc2728532439@nixpkgs.nixlore.dev>
References: <484076@nixpkgs.nixlore.dev> <484076.rc2728532439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484076#discussion_r2731675937
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -25,6 +26,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-a6Ug4ZdeTFDckx7q6R6jfBmLihc3RIhfiJW4QyX51FY=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isMusl [
> +    (fetchpatch {
> +      url = "https://hina.lysator.liu.se/pub/gentoo-portage/sys-apps/iproute2/files/iproute2-6.18.0-musl.patch";

Everything I'm doing is based on staging anyway, it's fine to wait for eventual inclusion in master
