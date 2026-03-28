From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make `warnOnInstantiate` recurse into `overrideAttrs` result
Date: Sat, 28 Mar 2026 17:14:52 +0000
Message-ID: <488797.rc3005065490@nixpkgs.nixlore.dev>
In-Reply-To: <488797.rc2996231954@nixpkgs.nixlore.dev>
References: <488797@nixpkgs.nixlore.dev> <488797.rc2996231954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488797#discussion_r3005065490
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -20,7 +20,7 @@ let
>      prefix: pkg:
>      if pkg ? meta.position && isString pkg.meta.position then "${prefix}${pkg.meta.position}" else "";
>  in
> -{
> +rec {

Updated to avoid it.
