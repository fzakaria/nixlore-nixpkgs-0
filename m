From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: 1.3.7 -> 1.3.8
Date: Sat, 07 Mar 2026 13:47:41 +0000
Message-ID: <491622.rc2899757074@nixpkgs.nixlore.dev>
In-Reply-To: <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
References: <491622@nixpkgs.nixlore.dev> <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491622#discussion_r2899757074
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
> @@ -66,11 +63,16 @@ stdenv.mkDerivation rec {
> [...]
>      # even though it works perfectly well multi-threaded.
>      substituteInPlace Makefile \
>        --replace 'JOBS=1' "JOBS=$NIX_BUILD_CORES"
> +    # For some reason, the Makefile doesn't link
> +    # with libcurl and openal when ClassiCube requires them.
> +    substituteInPlace Makefile \
> +      --replace '-lX11 -lXi -lpthread -lGL -ldl -lm' \
> +                '-lX11 -lXi -lpthread -lGL -ldl -lm -lcurl -lopenal'

```suggestion
      --replace-fail '%NIXPKGS_FONT_PATH%' "${finalAttrs.font_path}"
   # ClassiCube's Makefile hardcodes JOBS=1 for some reason,
   # even though it works perfectly well multi-threaded.
   substituteInPlace Makefile \
     --replace-fail 'JOBS=1' "JOBS=$NIX_BUILD_CORES"
    # For some reason, the Makefile doesn't link
    # with libcurl and openal when ClassiCube requires them.
    substituteInPlace Makefile \
      --replace-fail '-lX11 -lXi -lpthread -lGL -ldl -lm' \
                '-lX11 -lXi -lpthread -lGL -ldl -lm -lcurl -lopenal'
```
