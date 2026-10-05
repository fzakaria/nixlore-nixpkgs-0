From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 15:10:09 +0000
Message-ID: <553221.rc4185549657@nixpkgs.nixlore.dev>
In-Reply-To: <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev> <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#discussion_r4185549657
X-GitHub-Login: RaitoBezarius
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

This is now quadratic again. Keep the directory glob that was used before, Bash's glob will use batched syscalls to getdents64 instead of per-entry stat.
