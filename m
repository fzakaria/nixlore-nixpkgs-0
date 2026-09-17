From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Thu, 17 Sep 2026 17:55:15 +0000
Message-ID: <541149.rc4039905854@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc4026165108@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc4026165108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r4039905854
X-GitHub-Login: Sighery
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

I can also learn from some other module that does it the proper way, do you know any off the top of your head? I'll try to find the functions you mention meanwhile, and possibly some other example module.
