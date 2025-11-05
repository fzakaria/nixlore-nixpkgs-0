From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Wed, 05 Nov 2025 15:49:12 +0000
Message-ID: <458519.rc2495142905@nixpkgs.nixlore.dev>
In-Reply-To: <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2495142905
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    desktop-file-utils
> +    appstream
> +    glib
> +    pkg-config
> +    gtk4
> +    libadwaita
> +    gobject-introspection
> +  ];

Most of the `buildInputs` (runtime dependencies) are actually build dependencies (`nativeBuildInputs`)

```suggestion
  nativeBuildInputs = [
    appstream
    desktop-file-utils
    glib
    gobject-introspection
    gtk4
    meson
    ninja
    pkg-config
    pythonEnv
    wrapGAppsHook4
  ];

  buildInputs = [
    gtk4 # You can omit this if you want, as libadwaita already propagates it
    libadwaita
  ];
```
