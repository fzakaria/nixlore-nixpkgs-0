From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 20:53:45 +0000
Message-ID: <446211.rc2384325812@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384325812
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    find . -type f -exec sed -i 's#/bin/rm#rm#g' {} +
> +  '';
> +
> +  buildPhase = ''
> +    make csrc
> +    cd csrc
> +    # Using -std=gnu89 to prevent errors that occur with default args
> +    make CC='gcc -std=gnu89 -w -Wno-error=int-conversion'

Another option to override `CC` handling instead of `CC='gcc -std=gnu89 -w -Wno-error=int-conversion'` is to use `env.NIX_CFLAGS_COMPILE = "-std=gnu89 -w -Wno-error=int-conversion"`. THat way it should do a bit better when your `$CC` is not `gcc` (but `clang` or, say, some cross-thing).

`-std=gnu89 -w -Wno-error=int-conversion` is a huge code smell though. Any chance to fix those upstream?
