From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.2.12 -> 1.3.2
Date: Fri, 01 Aug 2025 10:02:52 +0000
Message-ID: <429489.rc2247538858@nixpkgs.nixlore.dev>
In-Reply-To: <429489.patch.ab65ee3bfe88@nixpkgs.nixlore.dev>
References: <429489@nixpkgs.nixlore.dev> <429489.patch.ab65ee3bfe88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429489#discussion_r2247538858
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -114,10 +114,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
>        --set ORT_STRATEGY "system" \
>        --set ORT_DYLIB_PATH "${onnxruntime}/lib/libonnxruntime.so"
> -
> -    rm -rf $out/lib/RapidRAW/resources
>    '';
>  
> +  postInstall = ''

Could you move this on top of `postFixup`?
