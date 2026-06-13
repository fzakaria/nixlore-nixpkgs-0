From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Sat, 13 Jun 2026 23:20:55 +0000
Message-ID: <529919.rc3408745421@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3384660682@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3384660682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3408745421
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -344,7 +344,11 @@ in
>      };
>  
>      security.acme.certs = lib.mkIf (cfg.tls.useACMEHost != null) {
> -      "${cfg.tls.useACMEHost}".reloadServices = [ "murmur.service" ];
> +      # Gracefully reload the TLS settings specified in murmur.ini
> +      # without interrupting service.
> +      "${cfg.tls.useACMEHost}".postRun = ''
> +        systemctl kill murmur.service --signal SIGUSR1

ReloadSignal is only available with Type=notify-reload, which murmur can't be
