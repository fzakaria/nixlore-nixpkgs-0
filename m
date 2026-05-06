From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 06 May 2026 05:55:34 +0000
Message-ID: <516579.rc3193301817@nixpkgs.nixlore.dev>
In-Reply-To: <516579.rc3188756114@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev> <516579.rc3188756114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#discussion_r3193301817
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

I added a test case that passes a tab, a space, a greek letter and double quotes to the compiler and checks that it indeed received them correctly. Both latest GCC and Clang seem to pass.
