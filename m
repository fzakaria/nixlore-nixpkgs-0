From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Thu, 08 Oct 2026 22:00:16 +0000
Message-ID: <513794.rc4224568180@nixpkgs.nixlore.dev>
In-Reply-To: <513794.patch.95e82728f50a@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev> <513794.patch.95e82728f50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#discussion_r4224568180
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -142,14 +158,27 @@ in
> [...]
> +          optional (cfg.token != null) "token:${cfg.token}"
> +          ++ optional (cfg.key != null) "key:${cfg.key}"
> +          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
>  
>          Restart = "on-failure";
>        };
>  
> +      preStart = optionalString (cfg.cert != null || cfg.key != null) ''

Please use `mkIf` here to avoid adding the option with the empty string as value when the condition is false.
