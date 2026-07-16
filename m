From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/music-assistant: add ports for spotify_connect, improve documentation
Date: Thu, 16 Jul 2026 08:54:09 +0000
Message-ID: <540462.rc3593988713@nixpkgs.nixlore.dev>
In-Reply-To: <540462.rc3567036192@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev> <540462.rc3567036192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462#discussion_r3593988713
X-GitHub-Login: SuperSandro2000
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

AirPlay does already work like that. We could patch in the code here https://github.com/music-assistant/server/blob/dev/music_assistant/providers/spotify_connect/__init__.py#L679 but there is no setting available even in advanced settings to change that.
