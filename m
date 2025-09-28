From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sun, 28 Sep 2025 00:16:02 +0000
Message-ID: <446211.rc2384398754@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384325812@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384325812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384398754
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

> `-std=gnu89 -w -Wno-error=int-conversion` is a huge code smell though. Any chance to fix those upstream?

Not unless the C codegen is changed, I assume. At a glance of the relevant Makefile (<https://github.com/CordyJ/OpenTxl/blob/fd980595d5b68a260d77869c0debc480fa13e2e7/Makefile-C>), it seems like it just relies on the C transpilation output of the `tpc` binary (from Turing+).
