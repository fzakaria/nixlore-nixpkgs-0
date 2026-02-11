From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 14:47:42 +0000
Message-ID: <489428.rc2793707894@nixpkgs.nixlore.dev>
In-Reply-To: <489428.r3785279565@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev> <489428.r3785279565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#discussion_r2793707894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ladspa-plugins/default.nix b/pkgs/applications/audio/ladspa-plugins/default.nix
> @@ -46,8 +46,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -    patchShebangs --build . ./metadata/ makestub.pl
> -    cp ${automake}/share/automake-*/mkinstalldirs .
> +    patchShebangs .
> +    substituteInPlace util/Makefile.am --replace-fail "ranlib" "$RANLIB"
> +    substituteInPlace gsm/Makefile.am --replace-fail "ranlib" "$RANLIB"
> +    substituteInPlace gverb/Makefile.am --replace-fail "ranlib" "$RANLIB"

```suggestion
    substituteInPlace {gsm,gverb,util}/Makefile.am \
      --replace-fail "ranlib" "$RANLIB"
```
