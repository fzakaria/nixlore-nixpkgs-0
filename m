From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix gdk-pixbuf-loader on Darwin
Date: Mon, 20 Jul 2026 02:06:55 +0000
Message-ID: <516039.rc3611727941@nixpkgs.nixlore.dev>
In-Reply-To: <516039.patch.fcb93515f3a1@nixpkgs.nixlore.dev>
References: <516039@nixpkgs.nixlore.dev> <516039.patch.fcb93515f3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516039#discussion_r3611727941
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
> @@ -65,6 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # FIXME: This patch should be made unconditional the next time librsvg is
> +  # updated.
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # https://gitlab.gnome.org/GNOME/librsvg/-/work_items/1161
> +    (fetchpatch2 {
> +      url = "https://gitlab.gnome.org/GNOME/gtk-osx/-/raw/2c1492036ff92d1c87d7b7a4c3c5a7a3f042f825/patches/librsvg-libpixbufloader-install-names.patch";

I tried this patch in #513484, it does not apply cleanly since #524318 which pulled a commit ([7904287](https://gitlab.gnome.org/GNOME/librsvg/-/commit/7904287a301498868c65d084358d269abd5a0359)) that significantly rewrote the script

I had to add this to get it to work:

```nix
  postPatch = (previousAttrs.postPatch or "") + ''
    substituteInPlace gdk-pixbuf-loader/meson_install.py \
      --replace-fail "args.gdk_pixbuf_moduledir" "args.moduledir"
  '';
```

Although this still relies on fuzzy patching and is somewhat fragile.
