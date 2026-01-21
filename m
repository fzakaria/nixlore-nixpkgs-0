From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Wed, 21 Jan 2026 15:29:48 +0000
Message-ID: <446211.rc2713097932@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2710640182@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2710640182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2713097932
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make csrc
> +    cd csrc
> +    make CC=$CC LD=$CC

better not rewrite whole phases and only change make flags: https://github.com/NixOS/nixpkgs/blob/77ef7a29d276c6d8303aece3444d61118ef71ac2/pkgs/by-name/dw/dwm/package.nix#L37-L45 (specifically the CC line, the rest might not be related)

might need to use this in `preConfigure` if the setup is more complicated than a single ready-to-use Makefile
