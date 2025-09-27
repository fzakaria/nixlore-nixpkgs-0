From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 23:41:51 +0000
Message-ID: <446211.rc2384389562@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384325281@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384325281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384389562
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

Tried adding the flag to each of the `make` calls across both packages, but it causes errors in everything except for OpenTxl's test suite. Every other Makefile seems to assume that everything is run sequentially, so there are various errors when running in parallel
