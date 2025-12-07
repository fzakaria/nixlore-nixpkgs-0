From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sun, 07 Dec 2025 06:26:47 +0000
Message-ID: <464475.rc2596052586@nixpkgs.nixlore.dev>
In-Reply-To: <464475.rc2595436175@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev> <464475.rc2595436175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#discussion_r2596052586
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -22,10 +23,10 @@ if ! [ -f "$SSL_CERT_FILE" ]; then
> [...]
> -eval "curl+=($curlOptsList)"
> +curl+=("${curlOptsList[@]}")
>  
>  curl+=(
> -    $curlOpts
> +    ${curlOpts[*]}
>      $NIX_CURL_FLAGS
>  )

> If we source the stdenv setup, is this all just a set of `appendToVar` calls?

Not for `curlOpts` in an out-of-tree project.

We currently warn against `curlOpts` specified as a list, and expand it in the build script as if it were a string.
