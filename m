From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Tue, 23 Dec 2025 11:27:50 +0000
Message-ID: <456989.rc2642892366@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2622038916@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2622038916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2642892366
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -235,8 +338,47 @@ in
> [...]
> +          !(builtins.elem cfg.bind_to_address [
> +            "localhost"
> +            "127.0.0.1"
> +          ])
> +          && !cfg.openFirewall
> +        )
> +        "Using '${cfg.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
> +

> I'm using other means to access mpd, how can I remove this warning without setting `services.mpd.openFirewall = true;`?
> 
> ```
> evaluation warning: Using 'any' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.
> ```

How do you access `mpd`?
