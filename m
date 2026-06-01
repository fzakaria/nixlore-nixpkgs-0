From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 20:05:47 +0000
Message-ID: <526821.rc3336834942@nixpkgs.nixlore.dev>
In-Reply-To: <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3336834942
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

Should this preserve to old behaviour for old installs?
```suggestion
      default = if lib.versionAtLeast config.system.stateVersion "26.11" then
        false
      else
        cfg.nssmdns4 || cfg.nssmdns6;
```

While I don't think people are depending on the reverse DNS behavour, people might be depending on the forward resolution of non-`.local` domains, and we should not just silently change the behaviour.
