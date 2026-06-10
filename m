From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Wed, 10 Jun 2026 00:23:42 +0000
Message-ID: <529919.rc3384660682@nixpkgs.nixlore.dev>
In-Reply-To: <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3384660682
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

Thanks. Though I don't like that postRun is used here. The systemd unit setting `ReloadSignal` might be the better way to do this, but still need to look into it.

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#ReloadSignal=
