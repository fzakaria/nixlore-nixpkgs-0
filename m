From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscache: Add option to put extra files into the chroot
Date: Thu, 27 Aug 2026 21:24:21 +0000
Message-ID: <515923.rc3875988242@nixpkgs.nixlore.dev>
In-Reply-To: <515923.patch.a02100c2e81e@nixpkgs.nixlore.dev>
References: <515923@nixpkgs.nixlore.dev> <515923.patch.a02100c2e81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515923#discussion_r3875988242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -75,6 +83,19 @@ in
> [...]
> +        default = null;
> +        type = lib.types.nullOr lib.types.pathInStore;
> +        description = ''
> +          Directory with additional files to copy into the server chroot.
> +
> +          Vanilla dnscahe does not recognize any files other than those managed by other
> +          options of this service, but that option might be necessary if additional
> +          patches were applied to the "djbdns" package via nixpkgs overlay.

I am not a fan of out of tree things like this. Can we make this more generic? Or just expose the package, so that it can be easily overriden from the outside.
