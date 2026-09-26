From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 26 Sep 2026 19:56:28 +0000
Message-ID: <515825.rc4112581059@nixpkgs.nixlore.dev>
In-Reply-To: <515825.rc3522956555@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.rc3522956555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r4112581059
X-GitHub-Login: turboMaCk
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

since this is using `buildNpmPackage` I would stick with output that it uses by default even if we do something a bit custom here.
