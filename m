From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 03:06:58 +0000
Message-ID: <451514.rc2434433464@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434433464
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    ./fix-darwin-build.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    freetype
> +    SDL
> +    smpeg
> +  ];

I am not totally sure these are correct in the presence of cross‐compilation, as I believe the `sdl-config` would give the flags for the build rather than host platform. My understanding is that you want the `sdl-config` from the *host* platform `SDL` instead – when building cross, the executable will be for the build platform.

I am not sure exactly how this should be expressed; `export PATH=${lib.getDev SDL}/bin:$PATH` would do it, I believe, but is inelegant. The ideal thing may be to patch the build to use `pkg-config` instead, since we’re already touching those lines, and drop these from `nativeBuildInputs`.

I could be wrong here, though; cc @NixOS/sdl perhaps?
