From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Mon, 15 Jun 2026 02:04:03 +0000
Message-ID: <529919.rc3410688467@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3384660682@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3384660682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3410688467
X-GitHub-Login: felixsinger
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

Looks good, thanks!
