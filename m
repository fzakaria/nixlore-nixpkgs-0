From: "wrrrzr" <wrrrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 14:51:08 +0000
Message-ID: <431963.rc2263198049@nixpkgs.nixlore.dev>
In-Reply-To: <431963.rc2263118420@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.rc2263118420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2263198049
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cfg = config.services.byedpi;
> +  params = lib.concatStringsSep " " cfg.params;
> +in
> +{
> +  options.services.byedpi = {
> +    enable = lib.mkEnableOption "the ByeDPI service";
> +    package = lib.mkPackageOption pkgs "byedpi" { };
> +    params = lib.mkOption {

I look at [zapret service](https://github.com/NixOS/nixpkgs/blob/9451bb51c25b61fe8955189178b93a2e0e62e0a9/nixos/modules/services/networking/zapret.nix) as base, zapret service uses `params` arg
