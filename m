From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Mon, 08 Sep 2025 11:27:18 +0000
Message-ID: <440273.rc2329957368@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326754089@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326754089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2329957368
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/update.sh b/pkgs/development/compilers/llvm/update.sh
> @@ -20,36 +20,10 @@ sed -Ei \
>  
>  readonly ATTRSET="llvmPackages_$VERSION_MAJOR"
>  
> -if [ "$VERSION_MAJOR" -ge "14" ]; then
> -  readonly SOURCES=(
> -    "llvm.monorepoSrc"
> -  )

I'm still confused, sorry. Previously, we included lots of extra sources for all versions other than 13, including later ones.  The 12 drop removes those, even though they affect versions _later_ than 13 as well.  If it was wrong to ever do that for versions _later_ than 13, as opposed to earlier, it's confusing for that change to be made in the 12 drop commit without additional explanation, so maybe you could clean this up in between the 12 drop and the 13 drop?
