From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scrutiny: harden systemd service
Date: Sun, 22 Feb 2026 00:07:23 +0000
Message-ID: <490630.rc2836853736@nixpkgs.nixlore.dev>
In-Reply-To: <490630.rc2835931364@nixpkgs.nixlore.dev>
References: <490630@nixpkgs.nixlore.dev> <490630.rc2835931364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490630#discussion_r2836853736
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -236,6 +236,40 @@ in
> [...]
> +          ProtectSystem = "strict";
> +          ProtectProc = "invisible";
> +          ProcSubset = "pid";
> +          RestrictAddressFamilies = [
> +            "AF_NETLINK"
> +            "AF_INET"
> +            "AF_INET6"
> +          ];

I added `AF_UNIX`
