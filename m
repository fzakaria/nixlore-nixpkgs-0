From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 23 Jun 2026 23:09:05 +0000
Message-ID: <534694.rc3463486180@nixpkgs.nixlore.dev>
In-Reply-To: <534694.patch.8bed1ba09d4a@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.patch.8bed1ba09d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3463486180
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -53,7 +47,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
>    ];
>  
> -  env.ORCA = "orca"; # get orca from $PATH
> +  postPatch = ''
> +    substituteInPlace data/start-cosmic \
> +      --replace-fail '/usr/bin/cosmic-session' "${placeholder "out"}/bin/cosmic-session" \

Why are we using `builtin.placeholder` here when this can very easily be `$out`?
