From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 19:46:32 +0000
Message-ID: <526821.rc3336730385@nixpkgs.nixlore.dev>
In-Reply-To: <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3336730385
X-GitHub-Login: Stebalien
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

This assertion isn't necessary, but I figure it might avoid some confusion. It could also just be a warning.
