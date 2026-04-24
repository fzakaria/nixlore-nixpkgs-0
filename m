From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] porsmo: removed alsa-lib from darwin version of derivation.
Date: Fri, 24 Apr 2026 15:23:11 +0000
Message-ID: <503863.rc3138667505@nixpkgs.nixlore.dev>
In-Reply-To: <503863.patch.44474dd49c7a@nixpkgs.nixlore.dev>
References: <503863@nixpkgs.nixlore.dev> <503863.patch.44474dd49c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503863#discussion_r3138667505
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porsmo/package.nix b/pkgs/by-name/po/porsmo/package.nix
> @@ -26,9 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  buildInputs = [
> -    alsa-lib
> -  ];
> +  buildInputs =
> +    [ ]
> +    ++ lib.optionals (stdenv.isLinux) [
> +      alsa-lib
> +    ];

Why not simply?
```suggestion
  buildInputs = lib.optionals (stdenv.isLinux) [
    alsa-lib
  ];
```
