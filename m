From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Mon, 23 Mar 2026 07:38:33 +0000
Message-ID: <499538.rc2973357051@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2970054408@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2970054408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2973357051
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gtk-theme-name = "Adwaita"
> +    gtk-application-prefer-dark-theme = 0
> +    EOF
> +
> +    makeWrapper "${mono}/bin/mono" "$out/bin/XperiFirm" \
> +      --add-flags "$out/lib/xperifirm/${exe}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2 ]}" \
> +      --suffix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0" \

Additionally, the other open FOSS tool, newflasher https://github.com/NixOS/nixpkgs/pull/499564, is more or less expecting users to fetch their Sony firmwares using this tool, Xperifirm.

These 2 tools together let me fix my phone (which has Nix installed) stuck in a boot loop. The hardest part about the process tho was getting all the tooling working with Nix… which is part of the reason we package so much stuff.
