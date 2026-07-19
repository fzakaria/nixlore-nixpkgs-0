From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sun, 19 Jul 2026 09:34:30 +0000
Message-ID: <542581.rc3610300887@nixpkgs.nixlore.dev>
In-Reply-To: <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3610300887
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub/graphical.nix b/nixos/tests/grub/graphical.nix
> @@ -0,0 +1,54 @@
> [...]
> +      # GRUB only draws a background image when it is in graphical gfxterm
> +      # mode. Bake a marker string into the splash so the OCR check below can
> +      # only succeed when gfxterm actually rendered it; a silent fallback to
> +      # text mode would show the plain menu without this image (and its text).
> +      #
> +      # The image must be an 8-bit sRGB PNG, otherwise GRUB's png module fails
> +      # to load it and silently falls back to its default (non-graphical) menu.
> +      splash = pkgs.runCommand "grub-gfxterm-splash.png" { nativeBuildInputs = [ pkgs.imagemagick ]; } ''

This is pretty clever, nice.
