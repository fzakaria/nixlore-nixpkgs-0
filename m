From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Sat, 13 Jun 2026 03:36:33 +0000
Message-ID: <529919.rc3407332056@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3384660682@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3384660682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3407332056
X-GitHub-Login: magneticflux-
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

It seems to be common-"enough" knowledge that for some services, `reload` only updates certain "reloadable" options (as defined elsewhere by that service's documentation):

[StackOverflow#7374181](https://stackoverflow.com/a/7374203/9073728) from 2011
> However, depending on what server we're talking about, some options may not be changeable using `reload`; [...]

[AskUbuntu#105200](https://askubuntu.com/a/105202/966278) from 2012
> [...] however there may be certain services that "don't follow the rule" or that won't reload config files. Due to this you're probably safer with `restart`.

As long as its behavior is documented next to the definition of the service (and/or possibly as a comment in the generated config?), my opinion is that it falls within the expectations of a systemd service.
