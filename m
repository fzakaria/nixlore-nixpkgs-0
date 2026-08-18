From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflection: init at 0.4
Date: Tue, 18 Aug 2026 15:50:32 +0000
Message-ID: <553858.rc3805701701@nixpkgs.nixlore.dev>
In-Reply-To: <553858.patch.f0da025ffbd8@nixpkgs.nixlore.dev>
References: <553858@nixpkgs.nixlore.dev> <553858.patch.f0da025ffbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553858#discussion_r3805701701
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reflection/package.nix b/pkgs/by-name/re/reflection/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildInputs = [
> +    gtk4
> +    gtksourceview5
> +    libadwaita
> +    libpanel
> +    vte-gtk4
> +    libspelling
> +  ];

I ran `nix-init` and the result suggested some additions. It also seems that `libpanel` and `vte-gtk4` may not be required. 

```suggestion
  nativeBuildInputs = [
    blueprint-compiler
    cargo
    desktop-file-utils
    glib
    meson
    ninja
    pkg-config
    rustPlatform.cargoSetupHook
    rustc
    wrapGAppsHook4
  ];

  buildInputs = [
    cairo
    gdk-pixbuf
    glib
    gtk4
    gtksourceview5
    libadwaita
    libspelling
    openssl
    pango
    sqlite
  ];
```
