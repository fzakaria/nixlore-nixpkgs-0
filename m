From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 12:35:46 +0000
Message-ID: <431963.rc2262859616@nixpkgs.nixlore.dev>
In-Reply-To: <431963.r3100667039@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.r3100667039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2262859616
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,44 @@
> [...]
> +{
> +  options.services.byedpi = {
> +    enable = lib.mkEnableOption "the ByeDPI service";
> +    package = lib.mkPackageOption pkgs "byedpi" { };
> +    params = lib.mkOption {
> +      type = lib.types.str;
> +      default = "";
> +      example = "--split 1 --disorder 3+s --mod-http=h,d --auto=torst --tlsrec 1+s";

i'd rather use `listOf str`, since they can be merged in different modules and have their order adjusted
