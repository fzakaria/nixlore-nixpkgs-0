From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Thu, 28 May 2026 00:50:21 +0000
Message-ID: <503377.rc3314697352@nixpkgs.nixlore.dev>
In-Reply-To: <503377.patch.68241438a019@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.patch.68241438a019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3314697352
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-thumbnailer/package.nix b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    mkdir -p $out/share/thumbnailers
> +    (
> +      shopt -s failglob
> +
> +      for thumbnailer in ../glycin-loaders/glycin-*/glycin-*.thumbnailer.in; do
> +        substitute "$thumbnailer" "$out/share/thumbnailers/$(basename "''${thumbnailer%.in}")" \
> +          --subst-var-by "BINDIR" "$out/bin"
> +      done

hmm this also unconditionally copies `glycin-raw.thumbnailer`, which is a loader we don't compile, since it isn't enabled by default: https://gitlab.gnome.org/GNOME/glycin/-/blob/e4f68ac4e71ab1709ebab895b37324bf53bc1b95/meson_options.txt#L37-42

I tried a sample DNG file and unsurprisingly, it failed to create a thumbnail:
```console
> ./result/bin/glycin-thumbnailer -i file://$HOME/Downloads/L1004220.DNG -o ./out.thumb -s 512
Glycin Thumbnailer: Unknown image format: image/x-adobe-dng
```

Changing glycin-loaders to compile with `-Dloaders=glycin-heif,glycin-image-rs,glycin-jxl,glycin-raw,glycin-svg` produces a working thumbnail FWIW.
