From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 06 Dec 2025 20:46:33 +0000
Message-ID: <464475.rc2595436175@nixpkgs.nixlore.dev>
In-Reply-To: <464475.patch.cd13136f036d@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev> <464475.patch.cd13136f036d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#discussion_r2595436175
X-GitHub-Login: philiptaron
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

If we source the stdenv setup, is this all just a set of `appendToVar` calls?
