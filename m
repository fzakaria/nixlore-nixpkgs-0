From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sat, 06 Sep 2025 20:53:35 +0000
Message-ID: <440189.rc2328362104@nixpkgs.nixlore.dev>
In-Reply-To: <440189.patch.8e403558be2b@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.patch.8e403558be2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328362104
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -47,44 +53,57 @@ stdenv.mkDerivation rec {
> [...]
> +    wayland
> +    wayland-protocols
> +    wayland-scanner
>    ];
>  
> -  mesonFlags = [ "-Dimdkit=true" ];
> +  mesonFlags =
> +    lib.optionals withIMDKit [ "-Dimdkit=true" ]

why have an explicit `withIMDKit` option?
The release notes mention that it doesn't work on Wayland so this is an X11-only thing. :thinking: 

(and it's okay to have it always enabled when x11 is enabled, like it was before)
