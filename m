From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Sun, 05 Oct 2025 15:42:34 +0000
Message-ID: <447973.rc2404540751@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2404540751
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,52 @@
> [...]
> +let
> +  cfg = config.programs.openlinkhub;
> +  pkg = config.programs.openlinkhub.package;
> +in
> +{
> +  options.programs.openlinkhub = {
> +    enable = lib.mkEnableOption "openlinkhub";
> +    package = lib.mkPackageOption pkgs [ "delta" "openlinkhub" ] { };

There seems to be a bunch of configurable stuff at https://github.com/jurkovic-nikola/OpenLinkHub/blob/cee9c84553021f014bd3465eb3a2b2be75a52b03/src/config/config.go#L10-L40. Could you add a freeform json `settings` option?
