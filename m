From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zatackax: init at 1.1.0
Date: Sun, 02 Nov 2025 07:40:34 +0000
Message-ID: <457599.rc2484282311@nixpkgs.nixlore.dev>
In-Reply-To: <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
References: <457599@nixpkgs.nixlore.dev> <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457599#discussion_r2484282311
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zatackax/package.nix b/pkgs/by-name/za/zatackax/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    SDL_mixer
> +    SDL_ttf
> +    SDL_image
> +    SDL
> +    autoreconfHook
> +  ];

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    autoreconfHook
  ];

  buildInputs = [
    SDL_mixer
    SDL_ttf
    SDL_image
    SDL
  ];
```
> buildInputs: These are often programs and libraries used by the new derivation at run-time
https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-buildInputs

> nativeBuildInputs: These are programs and libraries used at build-time
https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-nativeBuildInputs

> strictDeps: By default, Nix doesn’t check that the dependencies do respect this difference, unless you use `strictDeps = true.`
