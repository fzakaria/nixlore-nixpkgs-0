From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Mon, 09 Mar 2026 23:33:51 +0000
Message-ID: <497090.rc2908500316@nixpkgs.nixlore.dev>
In-Reply-To: <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2908500316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    "VORBISLIB=vorbis"
> +    "SDL_CONFIG=sdl2-config"
> +    "USE_SDL2=1"
> +  ];
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    substituteInPlace Makefile --replace "/usr/local/games/quake" "$out/bin/qss-m"

```suggestion
    substituteInPlace Makefile --replace-fail "/usr/local/games/quake" "$out/bin/qss-m"
```
