From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 18:22:45 +0000
Message-ID: <533770.rc4603914544@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc4600425698@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc4600425698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4603914544
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -377,10 +377,104 @@ rec {
> [...]
> +              map (name: {
> +                inherit name;
> +                value = mkOutput name;
> +              }) outputs
> +            )
> +        )
> +        // passthru
> +        // {

I would want to avoid an `intersectAttrs` for performance reasons, as this runs for every derivation. This is the set that was previously accepted (seen by the zero rebuilds).
