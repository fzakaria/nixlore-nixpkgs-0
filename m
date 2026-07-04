From: "Myxogastria0808" <Myxogastria0808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 04 Jul 2026 18:00:13 +0000
Message-ID: <515825.rc3523632918@nixpkgs.nixlore.dev>
In-Reply-To: <515825.rc3522956555@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.rc3522956555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3523632918
X-GitHub-Login: Myxogastria0808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontNpmInstall = true;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    local moduleDir="$out/lib/node_modules/elm-watch"

@SuperSandro2000
Thank you for reviewig!
This package is a "npm package" for elm, so I think that this package should follow the conventions for converting npm packages to nixpkgs.
I understand that the path of npm packages are setted `/lib/node_modules/<package-name>`.
