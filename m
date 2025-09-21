From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Sun, 21 Sep 2025 13:15:41 +0000
Message-ID: <444328.rc2366226230@nixpkgs.nixlore.dev>
In-Reply-To: <444328.patch.1044c4d9024e@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev> <444328.patch.1044c4d9024e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#discussion_r2366226230
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -112,16 +118,19 @@ rec {
>        args
>      else
>        let
> +        hashTypes_ = unique ([ "hash" ] ++ hashTypes);

[nit] I'd find `hashTypes'` more idiomatic — it's basically what the `'` character in identifiers is there for.
