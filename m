From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 14:58:56 +0000
Message-ID: <431963.rc2263216750@nixpkgs.nixlore.dev>
In-Reply-To: <431963.rc2263118420@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.rc2263118420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2263216750
X-GitHub-Login: acid-bong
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

it's in minority + "params" isn't clear whether it's for CLI args or for a config file. "extraArgs" or "args" is more common for these kinda options
