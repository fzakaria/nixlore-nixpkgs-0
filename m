From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 03 Sep 2026 23:00:27 +0000
Message-ID: <552662.rc3929427247@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3927570951@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3927570951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3929427247
X-GitHub-Login: SFrijters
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

Since we're completely rewriting the mirrors file anyway with arrays instead of strings I don't see how this would make compatibility any worse...

i've pushed a commit that adds the prefix, adds some more extensive comments, and fixes up some small things (most notably, the existence of a matching mirror array was tested with a string compare).

Eventually this commit should be squashed but I'll leave it for now to make it easier to review compared to the previous state.
