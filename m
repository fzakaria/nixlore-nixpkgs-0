From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Wed, 01 Apr 2026 13:25:18 +0000
Message-ID: <500040.c4170088503@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#issuecomment-4170088503
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A shell script to build packages and compare them with `master` branch.
>
> ```shell
> PR=500040
> FONT_PACKAGES="winePackages.fonts dejavu_fonts dejavu_fonts.minimal dejavu_fonts.full-ttf constructium fairfax fairfax-hd kreative-square openmoji-color openmoji-black tex-gyre-math tex-gyre powerline"
> 
> mkdir -p results_master results_pr_"${PR}"
> 
> # Checkout and build packages on PR branch
> gh pr checkout --force "${PR}"
> 
> for i in $FONT_PACKAGES
> do
>   echo "$i"
>   nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o results_pr_"${PR}"/"$i" -A pkgs."$i"
>   echo
> done
> 
> # Checkout and build packages on master branch
> git switch master
> 
> for i in $FONT_PACKAGES
> do
>   echo "$i"
>   nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o results_master/"$i" -A pkgs."$i"
>   echo
> done
> 
> # Show diff of file paths
> for i in $FONT_PACKAGES
> do
>   echo "$i"
>   GIT_PAGER= git diff --no-index --word-diff --word-diff-regex='[-a-zA-Z0-9._]+' <(cd results_master; find -L "$i" -type f | sort) <(cd results_pr_"${PR}"; find -L "$i" -type f | sort)
>   echo
> done
> ```
Honestly this shouldn't matter.
