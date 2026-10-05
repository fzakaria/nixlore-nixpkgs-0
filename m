From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 16:18:29 +0000
Message-ID: <553221.rc4186223655@nixpkgs.nixlore.dev>
In-Reply-To: <553221.rc4185549657@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev> <553221.rc4185549657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#discussion_r4186223655
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -201,47 +201,68 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
> [...]
> -                rpaths["$dir"]=1
> -                extraAfter+=(-rpath "$dir")
> -                break
> -            fi
> +        [[ -n "${rpaths[$dir]:-}" ]] && continue
> +        [[ "$dir" != "${NIX_STORE:-}"/* ]] && continue
> +
> +        for file in "${!libs[@]}"; do

iirc the reason I did it like this is because one of these arrays was significantly shorter than the other, but I could be misremembering. I'll have to look more closely at the code again
