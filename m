From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Thu, 07 Aug 2025 13:13:49 +0000
Message-ID: <427165.rc2260291278@nixpkgs.nixlore.dev>
In-Reply-To: <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2260291278
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -150,10 +152,16 @@ url_to_name(){
>      local base
>      base=$(basename "$url" .git | cut -d: -f2)
>  
> -    if [[ $ref =~ ^[a-z0-9]+$ ]]; then
> -        echo "$base-${ref:0:7}"
> +    if ! test -z "$rootDir"; then

No need for the double-negative here (`!` and `-z`): this should be `test "$rootDir"` or `test -n "$rootDir"`.

(Personally I'd prefer to use `[[ ... ]]` tests, but the standard in this script is clearly Bash's `test` builtin.)
