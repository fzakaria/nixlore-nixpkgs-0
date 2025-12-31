From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 05:39:54 +0000
Message-ID: <471934.rc2654839967@nixpkgs.nixlore.dev>
In-Reply-To: <471934.rc2654817618@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.rc2654817618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2654839967
X-GitHub-Login: Misaka13514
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

https://github.com/NixOS/nixpkgs/blob/2dfa9e360c462934b68e22222268a15751aac407/nixos/modules/services/continuous-integration/github-runner/service.nix#L34-L39

`%t` `%S` `%L` in my code are Systemd Specifiers

It seems that they are not widely used in nixpkgs, should I expand them as `/run/jna`, `/var/lib/peerbanhelper`, `/var/log/peerbanhelper`?
