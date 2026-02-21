From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sat, 21 Feb 2026 13:06:47 +0000
Message-ID: <490641.rc2836169165@nixpkgs.nixlore.dev>
In-Reply-To: <490641.rc2835945877@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev> <490641.rc2835945877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#discussion_r2836169165
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -110,6 +110,36 @@ in
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"
> +        ];

Good catch, I did not know `unix_listen` existed, I might use it now, thanks!

I will add something like `++ lib.optionals (cfg.settings.api.unix_listen != "") ["AF_UNIX"]`.
