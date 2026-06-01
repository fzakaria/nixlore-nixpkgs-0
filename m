From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 22:39:29 +0000
Message-ID: <526821.rc3337561967@nixpkgs.nixlore.dev>
In-Reply-To: <526821.rc3336834942@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.rc3336834942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3337561967
X-GitHub-Login: Stebalien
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

The [docs](https://github.com/NixOS/nixpkgs/blob/749e4150a9c42559a8c50898b5d5a379ec391024/nixos/modules/misc/version.nix#L228-L253) are pretty clear on what `stateVersion` means. It wouldn't be the first time the nix docs and nix practice have diverged, but I'm going to stubbornly obey the docs as written unless there's a _very_ good reason to make an exception.

Anyways, while I agree that silently breaking changes are bad, I'd be shocked if this change causes any issues in practice. You'd either need to use non `.local` mDNS domains _or_, e.g., use the `host` command to resolve local IP addresses into hostnames via mDNS. On the other hand, this change will remove a 5 second for failed `gethostbyaddr` calls. In other words, this is a change is a bug fix wrapped in a technically-breaking change.
