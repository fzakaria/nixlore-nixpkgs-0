From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Wed, 16 Sep 2026 12:47:57 +0000
Message-ID: <541149.rc4026165108@nixpkgs.nixlore.dev>
In-Reply-To: <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r4026165108
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -118,9 +136,20 @@ in
> [...]
> +        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
> +
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
>        };
> +
> +      script = ''
> +        ${pkgs.syncthing-relay}/bin/strelaysrv \

There are some functions for shell param handling in nixpkgs lib, I wonder if we could use those instead of all this manual string building? There's also a function to escape shell args to avoid injection.

I'm on mobile currently, if you can't locate the functions that I'm talking about, I can dig them up for you later when I'm behind a keyboard.
