From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lunasvg, plutosvg, plutovg: Add module testers and cmake config options
Date: Thu, 24 Jul 2025 16:49:26 +0000
Message-ID: <428096.rc2229037959@nixpkgs.nixlore.dev>
In-Reply-To: <428096.patch.6f6cc673b8d8@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev> <428096.patch.6f6cc673b8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096#discussion_r2229037959
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -41,13 +43,26 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      validatePkgConfig
>    ];
> +
> +  buildInputs = lib.optional enable_freetype freetype;

`freetype` should be propagated since it's a public dependency: https://github.com/sammycage/plutosvg/blob/789067af5f18b342c801a5b392b63fb36721faa7/cmake/plutosvgConfig.cmake.in#L6
