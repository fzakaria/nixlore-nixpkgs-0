From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 12:20:24 +0000
Message-ID: <484995.rc2741370432@nixpkgs.nixlore.dev>
In-Reply-To: <484995.rc2741342863@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev> <484995.rc2741342863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#discussion_r2741370432
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -378,9 +382,9 @@ in
>              ])
>              || (lib.hasPrefix "/" cfg.settings.bind_to_address)
>            )
> -          && !cfg.openFirewall
> +          && (isNull cfg.openFirewall)
>          )
> -        "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
> +        "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients. To surpress this warning, set services.mpd.openFirewall explicitly to `false`";

I chose the quotes like that intentionally. the `bind_to_address` value is a string and therefor was given the `'` quotes, and `false` is a boolean so I chose the grave accent `.
