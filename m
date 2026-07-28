From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Tue, 28 Jul 2026 17:37:24 +0000
Message-ID: <541149.rc3667860052@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc3666942785@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc3666942785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3667860052
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -118,9 +136,16 @@ in
> [...]
> +
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
>        };
> +
> +      script = ''
> +        ${pkgs.syncthing-relay}/bin/strelaysrv \
> +          ${if (cfg.token != null) then "-token=$(cat $CREDENTIALS_DIRECTORY/token)" else ""} \

I don't know, but I applied the change and seems to work.
