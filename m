From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 20:21:52 +0000
Message-ID: <515904.rc3184275700@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181811772@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181811772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3184275700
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

As you may see here: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/security/tor.nix#L1284

Enabling `services.tor.client.transparentProxy.enable` automatically adds a entry into this list. Now I can simply not enable that option and do things manually, but as you may see, the same thing happens in `services.tor.client.dns.enable`, with the addition of the enablement of the `AutomapHostsOnResolve` too.

As this might change in the future (the things activated with `services.tor` options), do you think we should keep those options or do we write `TransPort`, `DNSPort`, and `AutomapHostsOnResolve` on our own?
