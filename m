From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 25 Nov 2026 22:01:07 +0000
Message-ID: <516579.rc4701378835@nixpkgs.nixlore.dev>
In-Reply-To: <516579.patch.a0f43a02ddbf@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev> <516579.patch.a0f43a02ddbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#discussion_r4701378835
X-GitHub-Login: andersk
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

We need `local LC_ALL=C` to prevent a multibyte character ending in 0x5C (backslash), like 許 = 0xB3 0x5C in `zh_TW.BIG5`, from evading the substitution.

Could also be optimized using [array substitution](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html#:~:text=the%20substitution%20operation%20is%20applied%20to%20each%20member%20of%20the%20array%20in%20turn).

```suggestion
    local LC_ALL=C
    (( $# == 0 )) || printf '"%s"\n' "${@//[\\\"]/\\&}"
```
