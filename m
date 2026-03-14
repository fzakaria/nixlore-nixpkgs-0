From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Sat, 14 Mar 2026 00:35:29 +0000
Message-ID: <497201.rc2934349841@nixpkgs.nixlore.dev>
In-Reply-To: <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2934349841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    chmod +x $out/opt/osmium
> +
> +    ln -s $out/opt/osmium $out/bin/
> +
> +    wrapProgramShell $out/opt/osmium \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +      --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/osmium \

Why do we need LD_LIBRARY_PATH if we auto patchefl already?
