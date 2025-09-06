From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:38:32 +0000
Message-ID: <440273.rc2328017510@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326754089@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326754089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328017510
X-GitHub-Login: emilazy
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

Look below: we are inlining it, because now `[ "$VERSION_MAJOR" -ge "14" ]` is always true. However, it’s true that some of these lines can be removed in the LLVM 12 drop, so I’ll squash those ones down.

These were already broken, by the way, because `monorepoSrc` is always used these days… but I am trying to be fairly mechanical here for ease of validation and review; can’t clean up everything weird about this package set in one go, but at least there’ll be less historical junk lying around.
