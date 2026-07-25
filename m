From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildergarden-maim: init at 0-unstable-2025-12-17
Date: Sat, 25 Jul 2026 21:30:44 +0000
Message-ID: <461467.rc3651084390@nixpkgs.nixlore.dev>
In-Reply-To: <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
References: <461467@nixpkgs.nixlore.dev> <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461467#discussion_r3651084390
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildergarden-maim/package.nix b/pkgs/by-name/wi/wildergarden-maim/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    libxext
> +    libxinerama
> +    libxrandr
> +    alsa-lib
> +  ];
> +
> +  # Needed for standalone
> +  NIX_LDFLAGS = "-lX11";

With `__structuredAttrs` enabled this will not be exported - it should probably live in `env` like `NIX_CFLAGS_COMPILE` below?
