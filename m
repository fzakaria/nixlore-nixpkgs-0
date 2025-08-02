From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.2.12 -> 1.3.2
Date: Sat, 02 Aug 2025 08:33:19 +0000
Message-ID: <429489.rc2249170140@nixpkgs.nixlore.dev>
In-Reply-To: <429489.patch.ab65ee3bfe88@nixpkgs.nixlore.dev>
References: <429489@nixpkgs.nixlore.dev> <429489.patch.ab65ee3bfe88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429489#discussion_r2249170140
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -109,13 +109,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # Ensure the resources directory exists before linking
> +    mkdir -p $out/lib/RapidRAW/resources
> +
> +    # link the .so file
> +    ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
> +
> +    # remove the .dylib file
> +    rm -rf $out/lib/RapidRAW/resources/libonnxruntime.dylib

Haven't tested, but I remember there's also a dll file? https://github.com/NixOS/nixpkgs/pull/425819#issuecomment-3111785726
