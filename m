From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: allow excluding more packages
Date: Mon, 08 Jun 2026 06:38:15 +0000
Message-ID: <529094.rc3371229534@nixpkgs.nixlore.dev>
In-Reply-To: <529094.patch.6bf70454f975@nixpkgs.nixlore.dev>
References: <529094@nixpkgs.nixlore.dev> <529094.patch.6bf70454f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529094#discussion_r3371229534
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -179,7 +179,25 @@ in
> [...]
> +          bluez-qt
> +          pkgs.openobex
> +          pkgs.obexftp
> +        ]
> +        ++ lib.optional config.networking.networkmanager.enable plasma-nm
> +        ++ lib.optional config.services.pulseaudio.enable plasma-pa
> +        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
> +        ++ lib.optional config.powerManagement.enable powerdevil

I am a little worried about powerdevil here, it might honestly be time to make it unconditional, given how many other things interact with it...
