From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 14:49:03 +0000
Message-ID: <489428.rc2793715100@nixpkgs.nixlore.dev>
In-Reply-To: <489428.r3785279565@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev> <489428.r3785279565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#discussion_r2793715100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -152,7 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    depsBuildBuild = [
>      pkg-config
> -  ];
> +  ] ++ lib.optionals withWayland [
> +      wayland-scanner
> +    ];

```suggestion
  ]
  ++ lib.optionals withWayland [
    wayland-scanner
  ];
```
see formatting check
