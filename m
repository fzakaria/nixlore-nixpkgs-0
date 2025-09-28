From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sun, 28 Sep 2025 09:09:55 +0000
Message-ID: <446211.rc2385145109@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384325281@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384325281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2385145109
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

Aha, `make` call should be fine then. Thank you for checking!
