From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Wed, 18 Nov 2026 21:42:57 +0000
Message-ID: <586590.rc4621261830@nixpkgs.nixlore.dev>
In-Reply-To: <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev> <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#discussion_r4621261830
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -40,6 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  # Remove with the first upstream release that links t_acl against the snprintf fallback.
> +  postPatch = ''

This also needs a conditional to avoid rebuilds, and the PR needs rebased to target staging-next.
