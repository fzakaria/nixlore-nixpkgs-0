From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Tue, 24 Nov 2026 18:01:14 +0000
Message-ID: <583190.rc4684345572@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4643731431@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4643731431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4684345572
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +          cp -rs ${joined}/* $out/
> +          # Remove the symlinked/read-only nix-support brought over by cp -rs
> +          chmod -R +w $out/nix-support || true
> +          rm -rf $out/nix-support
> +          # Create a fresh, fully writable directory for Nix's fixup hook
> +          mkdir -p $out/nix-support
> +        '';
> +      };

> I don't think we should burden software authors with nix details.

It's fine, thanks for the details. This is useful knowledge for me.

> Since Nix has full control over that environment concerns such as ABI compatibility, multiple versions of the same plugins typically disappear.

Yes, but that's specific to Nix. Everywhere else a common issue, especially for new users, is that some Magnum libraries get picked from `/usr/lib` and some other from `/usr/local/lib` because at some point in time some version got manually installed there and then forgotten, leading to some random ABI incompatibility breakage. That alone generates enough pain but is at least easy to discover and fix by running `ldd` on an executable and pruning the stale libraries. If loading plugins from multiple directories becomes possible, such mismatch gets significantly harder to debug because you have no way to know what gets loaded or what the priority order will be until you actually try.

Furthermore, adding something like a `MAGNUM_PLUGINS_DIR` env var will inevitably result in this variable being set unconditionally somewhere in a global environment by some users in an attempt to "fix things", at which point it's not possible to guarantee anything anymore and you can no longer isolate different apps depending on different builds of magnum from each other because they all are affected by this one env var. Not to mention security considerations if you can inject random libraries into executables just by setting an env var to point to some rogue proxy plugin.

The Homebrew package manager does something similar as Nix, putting each library installation into its own prefix, but then it ultimately symlinks everything into `/usr/local` or `/opt/homebrew` or whatever is the location today, making things work as expected.

I refuse to believe I'm the only package hitting this problem :D How do you deal with this in case of the `vlc` package or, say, `kimageformats`? They both have a ton of dependencies, so for example on Arch VLC is split into ~100 packages where the user installs just a subset (and installing each in a different prefix would mean having to set up 100 plugin search paths in VLC if that's even possible), in case of `kimageformats` it's a single package but it installs itself into `/usr/lib/qt6/plugins/imageformats/` in order for Qt to find the plugins at all (and thus I assume it has to have some custom handling in Nix as well).

All in all, the workaround with `magnum-with-plugins` makes sense to me. I wonder if maybe it could be reduced to one dependency less, `magnum-plugins` adding symlinks of magnum `*.so`s into itself so stuff depending directly on `magnum-plugins` would link against e.g. `<hash-prefix>/lib/libMagnumTrade.so` along with picking plugins from `<hash-prefix>/lib/magnum/`? And stuff depending only on `magnum` would only see the core plugins like `TgaImporter` and nothing else.
