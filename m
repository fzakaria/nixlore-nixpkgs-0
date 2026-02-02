From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Mon, 02 Feb 2026 15:54:41 +0000
Message-ID: <462319.rc2755042457@nixpkgs.nixlore.dev>
In-Reply-To: <462319.rc2711708022@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.rc2711708022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2755042457
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
> @@ -154,21 +154,28 @@ let
>              . ${../../stdenv/generic/setup.sh}
>              . ${../../build-support/setup-hooks/patch-shebangs.sh}
>              mkdir -p $out/bin
> -            for mode in 555 575 755 775
> +            modes=(555 575 755 775 777)
> +            for mode in "''${modes[@]}"

I disagree. The array adds complexity, and is only worth introducing once it's used twice, to avoid duplicating the mode list.
