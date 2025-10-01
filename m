From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole-ftl: fix `useDnsmasqConfig = true` and add test
Date: Wed, 01 Oct 2025 07:46:20 +0000
Message-ID: <434351.rc2393733863@nixpkgs.nixlore.dev>
In-Reply-To: <434351.patch.42097fb38973@nixpkgs.nixlore.dev>
References: <434351@nixpkgs.nixlore.dev> <434351.patch.42097fb38973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434351#discussion_r2393733863
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
> @@ -77,8 +77,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  passthru.settingsTemplate = ./pihole.toml;
> -  passthru.tests = nixosTests.pihole-ftl;
> +  passthru = {
> +    settingsTemplate = ./pihole.toml;
> +
> +    tests = {

nit: manually expanding `nixosTests.pi-hole` seems unnecessary
