From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `meta.outputs`
Date: Wed, 26 Nov 2025 23:41:27 +0000
Message-ID: <459780.rc2566730693@nixpkgs.nixlore.dev>
In-Reply-To: <459780.patch.681039bad3be@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev> <459780.patch.681039bad3be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780#discussion_r2566730693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -439,11 +441,16 @@ let
> [...]
>        # Used for the original location of the maintainer and team attributes to assist with pings.
>        maintainersPosition = any;
>        teamsPosition = any;
>  
>        identifiers = attrs;
> +
> +      # Output-specific metadata (shallow check, because cyclic)
> +      outputs = attrsOf attrs;

TODO: check first layer separately, once, because they may have wrong per-output attrs.
