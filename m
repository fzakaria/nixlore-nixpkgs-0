From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Fri, 05 Jun 2026 14:02:31 +0000
Message-ID: <526821.rc3363154893@nixpkgs.nixlore.dev>
In-Reply-To: <526821.rc3336730385@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.rc3336730385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3363154893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -287,6 +309,15 @@ in
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.nssmdns_full -> (cfg.nssmdns4 || cfg.nssmdns6);
> +        message = ''
> +          `services.avahi.nssmdns_full` requires one or both of `services.avahi.nssmdns4` and/or `services.avahi.nssmdns6` to be enabled.
> +        '';
> +      }
> +    ];

Fine for me like this
