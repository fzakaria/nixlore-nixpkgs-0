From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: enable structuredAttrs for libc, move env variable into env for patchelf
Date: Wed, 12 Aug 2026 14:04:45 +0000
Message-ID: <551835.rc3767126994@nixpkgs.nixlore.dev>
In-Reply-To: <551835.rc3766913238@nixpkgs.nixlore.dev>
References: <551835@nixpkgs.nixlore.dev> <551835.rc3766913238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551835#discussion_r3767126994
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -519,12 +519,13 @@ in
> [...]
> -            NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or "") + " -static-libstdc++";
> -          }
> -        );
> +        patchelf = super.patchelf.overrideAttrs (previousAttrs: {
> +          env =
> +            previousAttrs.env or { }
> +            // lib.optionalAttrs super.stdenv.hostPlatform.isMusl {
> +              NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + " -static-libstdc++";

In principle, yes, but env variables outside env should not exist anymore in nixpkgs (apart from possible stragglers / optional attrs like this - see the "env" related PRs in https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3651221292 / https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4908758899).

For `patchelf` in particular: it doesn't have any set currently, and after https://github.com/NixOS/nixpkgs/pull/548573 it will have `__structuredAttrs` enabled as well, so env variables outside of env wouldn't be respected anymore anyway.
