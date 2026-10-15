From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:52:13 +0000
Message-ID: <574361.rc4283172895@nixpkgs.nixlore.dev>
In-Reply-To: <574361.rc4282747166@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.rc4282747166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4283172895
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,22 +104,7 @@ let
> [...]
> -    # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
> -    # which always evaluates to `!true` for strings.
> -    else if isString licenses then
> -      false
> -    else
> -      # on a list, check if any of the licenses weren't free (boolean AND)
> -      any (l: !l.free or false) licenses;
> +  isUnfree = licenses: !(isFree licenses);

Moved it inline
