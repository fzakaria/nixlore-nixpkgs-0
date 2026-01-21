From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Wed, 21 Jan 2026 09:30:18 +0000
Message-ID: <462319.rc2711708022@nixpkgs.nixlore.dev>
In-Reply-To: <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2711708022
X-GitHub-Login: doronbehar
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

Nit: Although it is not strictly needed in the first commit that adds the loop over modes, it'd be nice to use the `modes` array from the start.
