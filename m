From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-luminous: 0.1.11 -> 0.1.13
Date: Tue, 06 Jan 2026 13:35:00 +0000
Message-ID: <476703.rc2664948172@nixpkgs.nixlore.dev>
In-Reply-To: <476703.patch.6bae009b6832@nixpkgs.nixlore.dev>
References: <476703@nixpkgs.nixlore.dev> <476703.patch.6bae009b6832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476703#discussion_r2664948172
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -42,18 +45,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    libgbm
> +    libGL
>      libxkbcommon
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/libexec/xdg-desktop-portal-luminous \
> +      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath [ wayland ]}

```suggestion
    patchelf --add-rpath ${lib.makeLibraryPath [ wayland ]} $out/libexec/xdg-desktop-portal-luminous
```

I'm not sure if it would launch other programs and propagate this
