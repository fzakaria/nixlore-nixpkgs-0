From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 09:04:11 +0000
Message-ID: <515904.rc3177884381@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177400897@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177884381
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +            default = 3128;
> +            example = 8080;
> +            description = "Port used for the squid proxy.";
> +          };
> +
> +        };
> +
> +        allowedDestinations = lib.mkOption {

I used the term "allowed" over exclude etc to follow `networking.firewall.allowedTCPPorts` for example, where "allowed" means the respective nftables action is "accept". Here in fact the allowedDestinations and similar options are "accept" in the nftables.
