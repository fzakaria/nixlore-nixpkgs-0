From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Wed, 24 Sep 2025 18:45:23 +0000
Message-ID: <445859.rc2376741014@nixpkgs.nixlore.dev>
In-Reply-To: <445859@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#discussion_r2376741014
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -45,21 +44,21 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> -    ln -s ${sfntly} third_party/externals/sfntly
> +    ln -s ${wuffs} third_party/externals/wuffs
>    '';
>  
>    configurePhase = ''
>      runHook preConfigure
> -    gn gen lib --args="is_debug=false is_official_build=true extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
> +    gn gen lib --args="is_debug=false is_official_build=true skia_use_system_icu=false extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"

I couldn't get aseprite to build without `skia_use_system_icu=false`, not sure if it's alright to keep this.
