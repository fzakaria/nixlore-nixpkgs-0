From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: remove compat code for GHC < 9.10
Date: Sat, 22 Nov 2025 11:43:12 +0000
Message-ID: <463791.rc2553094192@nixpkgs.nixlore.dev>
In-Reply-To: <463791.patch.7024499bf8b0@nixpkgs.nixlore.dev>
References: <463791@nixpkgs.nixlore.dev> <463791.patch.7024499bf8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463791#discussion_r2553094192
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -594,42 +594,36 @@ with haskellLib;
> [...]
> -          # darwin (case insensitive directory). Since we don't need them
> -          # during the build process, we can delete it to prevent a hash
> -          # mismatch on darwin.
> -          postFetch = ''
> -            rm -r $out/doc/?ndroid*
> -          '';
> -        };
> +  git-annex = lib.pipe super.git-annex [

Wouldn't it make sense to get rid of the `lib.pipe` invocation entirely? (and instead provide `super.git-annex` as an argument to `overrideCabal`)
