From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:04:22 +0000
Message-ID: <524225.rc3974812335@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3786338520@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3786338520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3974812335
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    cp -r . $out/share/antigravity/
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/share/antigravity/antigravity $out/bin/antigravity \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath desktopLibs} \
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"

Partly right, so LD_LIBRARY_PATH is gone. Libraries the main binary only dlopen()s (libnotify, libpulse, libsecret, libpipewire) now go through runtimeDependencies. But the bundled ANGLE libs (libGLESv2.so, libEGL.so) dlopen libGL.so.1 themselves, and runtimeDependencies only reaches executables, so without it the GPU process fell back to SwiftShader. appendRunpaths covers that.
