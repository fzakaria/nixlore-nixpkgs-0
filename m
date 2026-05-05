From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Tue, 05 May 2026 17:25:22 +0000
Message-ID: <515904.rc3190329146@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181811772@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181811772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3190329146
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +        DNSPort = lib.mkIf cfg.router.enable [
> +          {
> +            addr = "0.0.0.0";
> +            port = 9053;
> +          }
> +        ];
> +
> +        # Without mkForce it sets addr to 127.0.0.1 and later it cannot bind again as 0.0.0.0.

Removed the mkForce entirely and now handling transparent proxying Tor options manually.
