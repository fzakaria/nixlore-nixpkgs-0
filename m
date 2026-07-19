From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sun, 19 Jul 2026 13:34:12 +0000
Message-ID: <490641.rc3610646584@nixpkgs.nixlore.dev>
In-Reply-To: <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev> <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#discussion_r3610646584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -110,6 +108,38 @@ in
> [...]
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"
> +        ]
> +        ++ lib.optionals (cfg.settings.api.unix_listen != "") [ "AF_UNIX" ];

You can't access an undefined option like that. We also default to a TCP listener with no way to deconfigure that. We'd need to allow making `settings.api.listen` nullable and filter out null values from the resulting configuration.

```suggestion
        ++ lib.optionals ((cfg.settings.api.unix_listen or null) != null) [ "AF_UNIX" ];
```
