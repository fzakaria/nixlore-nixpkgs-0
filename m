From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Wed, 29 Apr 2026 12:48:16 +0000
Message-ID: <514492.rc3161079988@nixpkgs.nixlore.dev>
In-Reply-To: <514492.rc3160267798@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.rc3160267798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3161079988
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -366,9 +366,16 @@ rec {
>      :::
>    */
>    availableOn =
> -    platform: pkg:
> -    ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
> -    && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);
> +    platform:

Sounds good - done.
