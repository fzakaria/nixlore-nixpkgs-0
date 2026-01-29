From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 12:23:40 +0000
Message-ID: <484995.rc2741382604@nixpkgs.nixlore.dev>
In-Reply-To: <484995.rc2741342863@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev> <484995.rc2741342863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#discussion_r2741382604
X-GitHub-Login: SigmaSquadron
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

Well, sure. They won't render as markdown in the console output, but I'm okay either way.
