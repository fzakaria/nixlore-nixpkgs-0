From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad, nixos/mullvad-vpn: Match upstream config
Date: Thu, 12 Feb 2026 20:41:19 +0000
Message-ID: <476945.rc2800968541@nixpkgs.nixlore.dev>
In-Reply-To: <476945.patch.c001f7763cb5@nixpkgs.nixlore.dev>
References: <476945@nixpkgs.nixlore.dev> <476945.patch.c001f7763cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476945#discussion_r2800968541
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -27,6 +27,17 @@ with lib;
> [...]
>  
> +    enableEarlyBootBlocking = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        This option activates an additional oneshot systemd service to ensure that the daemon will
> +        start and block traffic before any network configuration will be applied.
> +        May conflict with non-Mullvad network configuration, so consider disabling if you do not need the feature.

Given this, it seems like a better default would be `false` so that users can choose whether they want to face this (possible) breakage, no?
