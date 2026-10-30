From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Fri, 30 Oct 2026 08:41:47 +0000
Message-ID: <580217.rc4421854456@nixpkgs.nixlore.dev>
In-Reply-To: <580217.patch.d6b6ed934046@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev> <580217.patch.d6b6ed934046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#discussion_r4421854456
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
> @@ -35,6 +40,31 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "USE_EXTERNAL_EXPAT" true)
>    ];
>  
> +  # Coin dlopens these libraries, so add their paths after RPATH shrinking.
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

TODO: check whether `(stdenv.hostPlatform.hasSharedLibraries && stdenv.hostPlatform.extensions.sharedLibrary == ".so")` is a better option
