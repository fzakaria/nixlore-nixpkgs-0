From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 20:50:10 +0000
Message-ID: <495100.rc2867875761@nixpkgs.nixlore.dev>
In-Reply-To: <495100.rc2867816068@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.rc2867816068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867875761
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +            coreutils
> +            gnugrep
> +          ]
> +        }
> +
> +    # Fix Paths in Desktop file
> +    sed -i -e "s|Exec=.*|Exec=$out/bin/polymath|g" $out/share/applications/polymath.desktop
> +    sed -i -e "s|Icon=.*|Icon=$out/share/pixmaps/polymath.png|g" $out/share/applications/polymath.desktop

the package still seems to output to $out/share/pixmaps, you need to move that to $out/share/icons/hicolor/512x512/apps/ and remove the pixmaps folder. Some launchers do respect $out/share/pixmaps, but others do not.
