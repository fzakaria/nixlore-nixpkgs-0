From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 14:01:53 +0000
Message-ID: <473274.rc2639976615@nixpkgs.nixlore.dev>
In-Reply-To: <473274.rc2639876338@nixpkgs.nixlore.dev>
References: <473274@nixpkgs.nixlore.dev> <473274.rc2639876338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473274#discussion_r2639976615
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -54,7 +54,8 @@ rustPlatform.buildRustPackage rec {
>  
>    postInstall = ''
>      mkdir -p $out/lib/xrizer/$platformPath
> -    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
> +    mv "$out/lib/libxrizer.so" "$out/lib/libxrizer_$platformLibName.so"
> +    ln -s "$out/lib/libxrizer_$platformLibName.so" "$out/lib/xrizer/$platformPath/vrclient.so"

I wasn't sure if removing the file from `$out/lib/libxrizer.so` was a good idea or not, as another project might want to link to it, so I'm fine with that.
