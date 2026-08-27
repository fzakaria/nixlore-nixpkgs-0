From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 27 Aug 2026 15:16:48 +0000
Message-ID: <556957.rc3873120895@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3873120895
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [
> +    gnome-themes-extra
> +    gdk-pixbuf
> +    librsvg
> +  ];
> +
> +  mesonFlags = [
> +    "-Dgnome_shell_version=${lib.versions.majorMinor gnome-shell.version}"

```suggestion
    (lib.mesonOption "gnome_shell_version" (lib.versions.majorMinor gnome-shell.version))
```
