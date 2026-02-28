From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 19:49:04 +0000
Message-ID: <495100.rc2867816068@nixpkgs.nixlore.dev>
In-Reply-To: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867816068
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

See #428824, please remove $out/share/pixmaps

it should just be Icon=\<icon-name>, not a path
