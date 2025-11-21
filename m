From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 21 Nov 2025 16:02:53 +0000
Message-ID: <439258.rc2550247795@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2550247795
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,268 @@
> [...]
> +            patchelf --set-rpath "\$ORIGIN:\$ORIGIN/../.." $p
> +          fi
> +        done
> +      ''
> +    # Recache package db which needs to happen because
> +    # we modify the package db
> +    + ''
> +      package_db=("$out"/lib/ghc*/lib/package.conf.d)

I think you don't need to use a bash array here since this will always succeed. This was just required for some bindists that sometimes used the hadrian and sometimes the old make dir layout depending on platform.
