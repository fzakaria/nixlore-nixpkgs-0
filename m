From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boundary-desktop: init at 2.6.3
Date: Thu, 01 Oct 2026 11:19:27 +0000
Message-ID: <568712.rc4154786553@nixpkgs.nixlore.dev>
In-Reply-To: <568712.rc4151582417@nixpkgs.nixlore.dev>
References: <568712@nixpkgs.nixlore.dev> <568712.rc4151582417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568712#discussion_r4154786553
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boundary-desktop/package.nix b/pkgs/by-name/bo/boundary-desktop/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    rm $out/bin/boundary-desktop
> +    makeWrapper $out/lib/boundary-desktop/boundary-desktop $out/bin/boundary-desktop \
> +      --add-flags "--no-sandbox" \
> +      --set NIXOS_OZONE_WL 1 \
> +      --set ELECTRON_OZONE_PLATFORM_HINT wayland
> +
> +    runHook postInstall
> +  '';

Thank you, this is a significant improvement over what I had. I applied it and
verified the result rather than just taking it on faith.

What I measured, same machine, running `boundary-desktop --version` before and after:

| | before | after |
|---|---:|---:|
| `libEGL.so.1` dlopen failures | 36 | 0 |
| `ERROR:` lines | 51 | 0 |
| "Exiting GPU process due to errors" | 3 | 0 |
| `GLib-GIO-CRITICAL` (GSettings schema) | 1 | 0 |

The only remaining output is Fontconfig warnings coming from my own /etc/fonts, not
from the package. `auto-patchelf: 0 dependencies could not be satisfied`, and the
binary launches.

Two things I had flagged to myself and could not fix on my own, which your version
resolves: the unresolved libEGL at runtime (the libglvnd/mesa/libgbm additions plus
addDriverRunpath) and the leftover Debian packaging in share/lintian and share/doc.

I also understand why the Wayland flags are now conditional on NIXOS_OZONE_WL and
WAYLAND_DISPLAY rather than forced - an X11 user should not get them.

Force-pushed. Please let me know if anything else needs changing.
