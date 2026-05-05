From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Tue, 05 May 2026 17:26:58 +0000
Message-ID: <515904.rc3190338813@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177409111@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177409111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3190338813
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +            # Without mkForce it sets addr to 127.0.0.1 and later it cannot bind again as 0.0.0.0.
> +            TransPort = lib.mkIf config.networking.tor.router.enable (
> +              lib.mkForce [
> +                {
> +                  addr = "0.0.0.0";
> +                  port = 9040;
> +                }
> +              ]

Handling these options manually now and without mkForce. Tor writes theirs if using its `transparentProxy.enable` option.
