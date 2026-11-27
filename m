From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Fri, 27 Nov 2026 22:41:29 +0000
Message-ID: <516579.rc4724168675@nixpkgs.nixlore.dev>
In-Reply-To: <516579.rc4701378835@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev> <516579.rc4701378835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#discussion_r4724168675
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -211,6 +211,21 @@ resolveLibDir() {
> [...]
> +# they tend to produce locale-dependent output while the argument parsing of
> +# CC binaries is locale-independent (Clang and GCC checked).
> +# E.g. with LC_ALL=C, `printf "%q\n"` escapes non-ascii characters using
> +# octal notation, but the CC binaries do not correctly de-escape them.
> +function escapeResponseArgs() {
> +    for i in "$@"; do
> +        echo '"'"${i//[\\\"]/\\&}"'"'
> +    done

I agree that array substitution is nicer here. I also forced the locale to be `LC_ALL=C` and updated the comment a little.
