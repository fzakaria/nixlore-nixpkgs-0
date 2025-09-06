From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 17:11:48 +0000
Message-ID: <440271.rc2327958090@nixpkgs.nixlore.dev>
In-Reply-To: <440271.patch.fb5a523d141f@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.patch.fb5a523d141f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2327958090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/subopt.bash b/pkgs/development/compilers/ghc/subopt.bash
> @@ -0,0 +1,80 @@
> [...]
> +    -enable-new-pm=0)
> +      shift 1
> +      ;;
> +    -mem2reg)
> +      expect "$2" -globalopt
> +      expect "$3" -lower-expect
> +      expect "$4" -enable-tbaa
> +      expect "$5" -tbaa

Lucky that the order of the -tbaa stuff is consistent :)
