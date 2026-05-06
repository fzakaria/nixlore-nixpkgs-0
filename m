From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 06 May 2026 14:19:11 +0000
Message-ID: <516579.rc3196156825@nixpkgs.nixlore.dev>
In-Reply-To: <516579.rc3188756114@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev> <516579.rc3188756114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#discussion_r3196156825
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -150,6 +150,14 @@ expandResponseParams() {
>      done
>  }
>  
> +function escapeResponseArgs() {
> +    for i in "$@"; do
> +        # Wrap the argument in double quotes and escape all backslashes and
> +        # double quotes.
> +        echo '"'"${i//[\\\"]/\\&}"'"'

Regarding the replace syntax, [here is the relevant part of Bash Reference Manual](https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion-1), especially the following:
> `${parameter//pattern/string}`
> ––
> If there are two slashes separating _parameter_ and _pattern_ (the second form above), all matches of _pattern_ are replaced with _string_.
