From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0 (Darwin: 2026.6.822.0)
Date: Sun, 19 Jul 2026 08:42:04 +0000
Message-ID: <542553.rc3610213713@nixpkgs.nixlore.dev>
In-Reply-To: <542553.rc3608976161@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev> <542553.rc3608976161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553#discussion_r3610213713
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
> @@ -198,7 +333,7 @@ stdenv.mkDerivation (finalAttrs: {
>              rg '([^/]+)\.yaml\b' --only-matching --replace '$1'
>          )"
>  
> -        for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
> +        for platform in x86_64-linux aarch64-linux; do

It would be nice to have, but as far as I can tell, the current implementation is only for Linux. Also, due to version discrepancies, we can't do it in the same cycle.
