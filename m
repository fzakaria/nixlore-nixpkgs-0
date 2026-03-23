From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Mon, 23 Mar 2026 06:55:32 +0000
Message-ID: <499538.rc2973210190@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2970054793@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2970054793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2973210190
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gtk-application-prefer-dark-theme = 0
> +    EOF
> +
> +    makeWrapper "${mono}/bin/mono" "$out/bin/XperiFirm" \
> +      --add-flags "$out/lib/xperifirm/${exe}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2 ]}" \
> +      --suffix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0" \
> +      --set GTK2_RC_FILES "$out/etc/gtk-2.0/gtkrc"

This makes it light theme base for everyone. This isn’t ideal, but dark themes are seem to be broken for this design for GTK. I would predict that the way uses would use this application is via `nix shell -p xperifirm` ephemeral shell to get the firmware & then have it uninstalled rather than keeping it installed long-term (especially being unfree) to fix a Sony phone issue. If this is the use case, users will tolerate a theme mismatch to unbrick a phone over having it be unreadable with their dark theme or match their theming (& as you noted, not much work is put into keeping GTK2 compat anyhow).
