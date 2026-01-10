From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sat, 10 Jan 2026 21:17:39 +0000
Message-ID: <475273.rc2678989946@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2678989946
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +          libXtst
> +          libxkbcommon
> +          wayland
> +        ]
> +      }\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}"
> +      exec "$out/lib/foldersync-desktop/bin/foldersync-desktop" "\$@"
> +      EOF
> +      chmod +x $out/bin/foldersync-desktop

I tried using this instead, with success
```
      makeWrapper $out/lib/foldersync-desktop/bin/foldersync-desktop $out/bin/foldersync-desktop \
        --set LD_LIBRARY_PATH="${
          lib.makeLibraryPath [
            alsa-lib
            fontconfig
            freetype
            glib
            gtk3
            libGL
            libX11
            libXi
            libXrender
            libXtst
            libxkbcommon
            wayland
          ]
        }\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}"
```
