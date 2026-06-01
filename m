From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 22:02:05 +0000
Message-ID: <526821.rc3337427935@nixpkgs.nixlore.dev>
In-Reply-To: <526821.rc3336834942@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.rc3336834942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3337427935
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -262,6 +262,28 @@ in
>        '';
>      };
>  
> +    nssmdns_full = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

There're quite a few places where we use `stateVersion` to avoid breaking config, too. IMO it's fine to break loudly (warning/evaluation error/build error) but silently changing behaviour should be avoided.
