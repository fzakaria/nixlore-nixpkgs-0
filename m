From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 13:24:52 +0000
Message-ID: <473274.rc2639876338@nixpkgs.nixlore.dev>
In-Reply-To: <473274.patch.261e6a65d9b1@nixpkgs.nixlore.dev>
References: <473274@nixpkgs.nixlore.dev> <473274.patch.261e6a65d9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473274#discussion_r2639876338
X-GitHub-Login: Scrumplex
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

I think it would be okay to just remove the link here and place the file in `$out/lib/xrizer/$platformPath/vrclient.so` only.
