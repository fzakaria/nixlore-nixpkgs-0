From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 03 Sep 2026 18:38:47 +0000
Message-ID: <552662.rc3927570951@nixpkgs.nixlore.dev>
In-Reply-To: <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3927570951
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +122,56 @@ tryHashedMirrors() {
> [...]
>  resolvedUrls=()
> -for url in "${urls[@]}"; do
> -    if test "${url:0:9}" != "mirror://"; then
> -        resolvedUrls+=("$url")
> -    else
> -        url2="${url:9}"; echo "${url2/\// }" > split; read site fileName < split
> -        #varName="mirror_$site"
> -        varName="$site" # !!! danger of name clash, fix this

The potential name clash could still happen as we are still using the varname way of listing each mirror group.

We might need to keep the comment.
