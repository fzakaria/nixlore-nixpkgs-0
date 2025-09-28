From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sun, 28 Sep 2025 00:12:09 +0000
Message-ID: <446211.rc2384397362@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384325812@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384325812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384397362
X-GitHub-Login: MysteryBlokHed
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

Done by setting `env.NIX_CFLAGS_COMPILE = "-std=gnu89"`

I should note that the reason I initially chose to do it the way I did was that the upstream Makefile has these defaults:
```env
CC = gcc -w -Wno-error=int-conversion 
CFLAGS = -m64 -c -O -fno-inline -I .
LD = gcc
LDFLAGS = -m64 
LDLIBS = -lm
RLFLAGS = -r 
EXE =
```
(<https://github.com/CordyJ/OpenTxl/blob/fd980595d5b68a260d77869c0debc480fa13e2e7/src/makefiles/c/Makefile#L16-L22>)

So I thought it'd be easiest to just prepend the `-std=gnu89`. Didn't know about `NIX_CFLAGS_COMPILE`

(`-std=gnu89` I added because there are errors about implicit function declarations that appear with C90 and later, and "C++ style" comments are also used that cause errors with just `-std=c89`)
