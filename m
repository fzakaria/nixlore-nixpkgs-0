From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Sat, 14 Mar 2026 11:52:24 +0000
Message-ID: <497201.rc2935200045@nixpkgs.nixlore.dev>
In-Reply-To: <497201.rc2934349841@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.rc2934349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2935200045
X-GitHub-Login: twoneis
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

The issue I ran into without it is `Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory` and resulting errors. I did now notice that the libPath here is way too big, just `libglvnd` suffices. If `patchelf --set-rpath` is preferred, I could try to fix it that way instead.
