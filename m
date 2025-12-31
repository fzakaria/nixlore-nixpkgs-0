From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 07:23:10 +0000
Message-ID: <471934.rc2654936287@nixpkgs.nixlore.dev>
In-Reply-To: <471934.rc2654817618@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.rc2654817618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2654936287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,160 @@
> [...]
> +    enable = lib.mkEnableOption "PeerBanHelper service";
> +    package = lib.mkPackageOption pkgs "peerbanhelper" { };
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "%S/peerbanhelper";
> +      defaultText = lib.literalExpression ''"%S/peerbanhelper"'';
> +      description = "The data directory for PeerBanHelper.";

imo this is a good idea, but you should make users know what to fill in and what it means
