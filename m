From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Fri, 08 Aug 2025 14:06:50 +0000
Message-ID: <427165.rc2263084974@nixpkgs.nixlore.dev>
In-Reply-To: <427165.rc2260291278@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.rc2260291278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2263084974
X-GitHub-Login: YorikSar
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

Sure, changed.
