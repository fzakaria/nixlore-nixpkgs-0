From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Tue, 13 Jan 2026 11:16:07 +0000
Message-ID: <456989.rc2685953759@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2622038916@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2622038916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2685953759
X-GitHub-Login: a-kenji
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

I actually have the same problem.

```
without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.
```

I think that warning is a little unexpected for me for nixpkgs services?

`mpd.openFirewall` opens the wirewall on all interfaces.

A lot of services have this as a convenience function, but also usually have the `config.port` setting, which consumers can use to manually open the port on specific interfaces. 

My preference would be to remove the warning alltogether.

Alternatives:
We could check every interface and if `config.port` is enabled on one of them.
