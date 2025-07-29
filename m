From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: Fix arm64-apple-darwin builds
Date: Tue, 29 Jul 2025 16:13:58 +0000
Message-ID: <429353.rc2240342573@nixpkgs.nixlore.dev>
In-Reply-To: <429353.patch.ec50b11d4f54@nixpkgs.nixlore.dev>
References: <429353@nixpkgs.nixlore.dev> <429353.patch.ec50b11d4f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429353#discussion_r2240342573
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -29,11 +29,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
> -  postPatch = ''
> -    rm -r vendor/raylib/{linux,macos,macos-arm64,wasm,windows}
>  
> -    patchShebangs --build build_odin.sh
> -  '';
> +  postPatch =
> +    lib.optionalString (stdenv.hostPlatform.system == "aarch64-darwin") ''

I guess `lib.optionalString (stdenv.hostPlatform.system == "aarch64-darwin")` isn't really necessary here?
