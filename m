From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 15:09:43 +0000
Message-ID: <553221.rc4185545143@nixpkgs.nixlore.dev>
In-Reply-To: <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev> <553221.patch.b7d735da625c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#discussion_r4185545143
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -201,47 +201,68 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
> [...]
> -        if dir2=$(realpath -s "$dir"); then
> -            dir="$dir2"
> -        else
> -            continue
> -        fi
>          while [ -z "${rpaths[$dir]:-}" ] && [[ "$dir" != "${NIX_STORE:-}"/* ]] && [ -L "$dir" ]; do
> -            if dir2=$(readlink "$dir"); then
> -                dir="dir2"

You have fixed here a real correctness bug, please split it into its own commit so that people can understand what happened.
