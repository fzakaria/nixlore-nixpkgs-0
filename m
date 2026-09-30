From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: reinit at 2026-08-23
Date: Wed, 30 Sep 2026 12:26:41 +0000
Message-ID: <568455.rc4144534723@nixpkgs.nixlore.dev>
In-Reply-To: <568455.patch.87838abea369@nixpkgs.nixlore.dev>
References: <568455@nixpkgs.nixlore.dev> <568455.patch.87838abea369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568455#discussion_r4144534723
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
> +        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
> +        ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
> +        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
> +        --dest $out/share/themes
> +
> +      # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
> +      rm -r $out/share/themes/*/gtk-2.0

It'd be great if you could have it such that the gtk 2 stuff that needs gtk-engine-murrine was never built in the first place. Consider sending a patch upstream?
