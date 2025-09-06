From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 18:08:59 +0000
Message-ID: <440271.rc2328106633@nixpkgs.nixlore.dev>
In-Reply-To: <440271.r3192387270@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.r3192387270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328106633
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-llvm-patches.nix b/pkgs/development/compilers/ghc/common-llvm-patches.nix
> @@ -0,0 +1,128 @@
> [...]
> +        excludes = [ "testsuite/*" ];
> +        hash = "sha256-0xYcjfvuzvbunSua4X5WvzGHZEnbrBnQEJ3BAt251MQ=";
> +      }
> +  )
> +]
> +
> +++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8") [
> +  # The backport of !13763 to 9.6 removed an unused import that is

https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13763
