From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 13:03:43 +0000
Message-ID: <556957.rc4155648634@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4155648634
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    gnome-themes-extra
> +    gdk-pixbuf
> +    librsvg
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonOption "gnome_shell_version" (lib.versions.majorMinor gnome-shell.version))
> +  ];

822 files under 6 `gtk-2.0` directories still get installed, every one referencing the murrine engine. Either patch the subdir out, or add an upstream `gtk2` option (e.g. see lassekongo83/stilo-themes#16).

```suggestion
  ];

  # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
  postPatch = ''
    substituteInPlace src/meson.build \
      --replace-fail "subdir('gtk-2.0')" ""
  '';
```
