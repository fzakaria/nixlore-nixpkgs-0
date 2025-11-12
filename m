From: "mima-hlavacek" <mima-hlavacek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Wed, 12 Nov 2025 08:57:33 +0000
Message-ID: <460141.rc2517455144@nixpkgs.nixlore.dev>
In-Reply-To: <460141.rc2515921942@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.rc2515921942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2517455144
X-GitHub-Login: mima-hlavacek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $LPDDIR/brdcpt720dwfilter
> +
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $LPDDIR/brprintconf_dcpt720dw
> +
> +    wrapProgram $LPDDIR/brprintconf_dcpt720dw \
> +      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \

I don't _quite_ understand this suggestion. `lib.getLib` is supposed to fetch the `lib` output of the package, but `libredirect` does not output a `lib`, just `out`. Is this some kind of a "we're transitioning towards all library packages outputting a `lib` and want the consuming code be ready for that" situation?
