From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Mon, 12 Oct 2026 06:49:22 +0000
Message-ID: <555011.rc4245322026@nixpkgs.nixlore.dev>
In-Reply-To: <555011.rc4244921461@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.rc4244921461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r4245322026
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -19,9 +19,29 @@ in
>      services.opencloud = {
>        enable = lib.mkEnableOption "OpenCloud";
>  
> -      package = lib.mkPackageOption pkgs "opencloud" { };
> -      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
> -      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
> +      package = lib.mkPackageOption pkgs "opencloud" {
> +        default = null;

The default is intentional here, to force people to choose their upgrade path without resorting to stateVersion fuckery.
