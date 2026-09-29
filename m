From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Tue, 29 Sep 2026 03:21:45 +0000
Message-ID: <499538.rc4129295289@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2970054408@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2970054408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r4129295289
X-GitHub-Login: ShadowRZ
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

> This is effectively a rescue tool for folks. I don’t know if that helps the case or not… I would expect most users would use it in an ephemeral shell to do a task & then drop this once a device is rescued.

@toastal Mono doesn't require GTK2, and will fallback to a builtin colorscheme if it don't have GTK2 in the library path. A causal running shows that it looks ok with Mono's builtin color scheme (it's also a light scheme), so I guess GTK2 is fine to be dropped.
