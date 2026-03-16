From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Mon, 16 Mar 2026 06:03:29 +0000
Message-ID: <497201.rc2938334856@nixpkgs.nixlore.dev>
In-Reply-To: <497201.rc2934349841@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.rc2934349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2938334856
X-GitHub-Login: applePrincess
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

I think the error you mentioned can be solved like 7e3940735af718435c7f34cbc1f0f9c0105e8159.
So yes need to add library path but not that much.
