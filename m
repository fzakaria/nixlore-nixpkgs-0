From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-material-gtk-theme: reinit at 0-unstable-2024-08-09
Date: Wed, 30 Sep 2026 12:26:30 +0000
Message-ID: <568425.rc4144533230@nixpkgs.nixlore.dev>
In-Reply-To: <568425.patch.502f736e8ab4@nixpkgs.nixlore.dev>
References: <568425@nixpkgs.nixlore.dev> <568425.patch.502f736e8ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568425#discussion_r4144533230
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    mkdir -p "$out/share/"{themes,icons}
> +    for i in "icons" "themes"; do
> +      cp -a "$i/"* "$out/share/$i"
> +    done
> +
> +    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
> +    rm -r "$out/share/themes/"*"/gtk-2.0"

It'd be great if you could have it such that the gtk 2 stuff that needs gtk-engine-murrine was never built in the first place. Consider sending a patch upstream?
