From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0-unstable-595.58.03
Date: Thu, 26 Mar 2026 20:42:26 +0000
Message-ID: <498407.rc2997563999@nixpkgs.nixlore.dev>
In-Reply-To: <498407.rc2997530388@nixpkgs.nixlore.dev>
References: <498407@nixpkgs.nixlore.dev> <498407.rc2997530388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498407#discussion_r2997563999
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
> @@ -1,38 +1,84 @@
> [...]
> +      postCheckout = ''
> +        cd $out
> +
> +        cp ${./tags.txt} SOURCE_TAGS
> +        mkdir PATCHES
>  
> -  nativeBuildInputs = [
> +        prev_tag=515.43.04

correct, see below: `if [ "$prev_tag" == "$tag" ]; then continue; fi`

there's no patch to apply for the very first tag since... it's the very first tag
