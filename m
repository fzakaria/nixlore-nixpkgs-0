From: "rstefanic" <rstefanic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: Fix arm64-apple-darwin builds
Date: Tue, 29 Jul 2025 14:58:29 +0000
Message-ID: <429353.rc2240142412@nixpkgs.nixlore.dev>
In-Reply-To: <429353.rc2240110393@nixpkgs.nixlore.dev>
References: <429353@nixpkgs.nixlore.dev> <429353.rc2240110393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429353#discussion_r2240142412
X-GitHub-Login: rstefanic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -29,11 +30,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
> -  postPatch = ''
> -    rm -r vendor/raylib/{linux,macos,macos-arm64,wasm,windows}
>  
> -    patchShebangs --build build_odin.sh
> -  '';
> +  postPatch =
> +    lib.optionalString (system == "aarch64-darwin") ''

Thanks. I wasn't sure what the best way to pull that in was. I've fixed it in this commit: https://github.com/NixOS/nixpkgs/pull/429353/commits/f4339f6824fb6f2cf4f13cd7b7c1516e8d11a717
