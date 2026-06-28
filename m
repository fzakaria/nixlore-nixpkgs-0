From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] ld64: disable hardening again
Date: Sun, 28 Jun 2026 17:46:00 +0000
Message-ID: <536365.rc3488291776@nixpkgs.nixlore.dev>
In-Reply-To: <536365.patch.dd5346915923@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev> <536365.patch.dd5346915923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365#discussion_r3488291776
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -138,6 +138,9 @@ stdenv.mkDerivation (finalAttrs: {
>      xar
>    ];
>  
> +  # ld built with this fails to link glib's gio
> +  hardeningDisable = [ "libcxxhardeningfast" ];
> +

I can confirm this allows ld to link Glib and my Swift work again.
