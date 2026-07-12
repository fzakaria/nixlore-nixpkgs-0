From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/music-assistant: add ports for spotify_connect, improve documentation
Date: Sun, 12 Jul 2026 20:12:13 +0000
Message-ID: <540462.rc3567036192@nixpkgs.nixlore.dev>
In-Reply-To: <540462.patch.2cb360de2322@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev> <540462.patch.2cb360de2322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462#discussion_r3567036192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -91,6 +97,15 @@ in
> [...]
> +        # Music Assistant does not configure the zeroconf_port, so all ephemeral ports are used
> +        # https://github.com/devgianlu/go-librespot#example-minimal-zeroconf-configuration
> +        lib.optionals (lib.elem "spotify_connect" cfg.providers) [
> +          {
> +            from = 32768;
> +            to = 65535;
> +          }
> +        ];

This is a monumentally bad idea. Can we set a port?
