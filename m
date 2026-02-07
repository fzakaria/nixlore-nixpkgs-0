From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: harden systemd service
Date: Sat, 07 Feb 2026 17:08:30 +0000
Message-ID: <487773.rc2777798323@nixpkgs.nixlore.dev>
In-Reply-To: <487773.rc2777720572@nixpkgs.nixlore.dev>
References: <487773@nixpkgs.nixlore.dev> <487773.rc2777720572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487773#discussion_r2777798323
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -196,11 +196,41 @@ in
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_NETLINK"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

Indeed, missed this, thanks!
