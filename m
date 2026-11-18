From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Wed, 18 Nov 2026 21:45:41 +0000
Message-ID: <586590.rc4621290312@nixpkgs.nixlore.dev>
In-Reply-To: <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev> <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#discussion_r4621290312
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -61,17 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      bashNonInteractive
>      libiconv
> -    libidn2
>      zlib
>      popt
>    ]
>    ++ lib.optional enableACLs acl
> +  ++ lib.optionals enableIDN ([ libidn2 ] ++ lib.optional stdenv.hostPlatform.isStatic libunistring)

This is also going to cause rebuilds, unfortunately. Maybe the Darwin fix should be split out separately, so it can go against staging-next while the rest can target staging and (presumably) backport to 26.05 and 26.11?
