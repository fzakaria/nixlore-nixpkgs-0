From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Mon, 12 Oct 2026 10:42:43 +0000
Message-ID: <555011.rc4247114506@nixpkgs.nixlore.dev>
In-Reply-To: <555011.rc4244921461@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.rc4244921461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r4247114506
X-GitHub-Login: dotlambda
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

We shouldn't set a default that leads to a type error. The solution is not to use `mkPackageOption`.
