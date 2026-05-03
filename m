From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 11:58:17 +0000
Message-ID: <516017.rc3178073667@nixpkgs.nixlore.dev>
In-Reply-To: <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3178073667
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -87,73 +72,70 @@ stdenvUsed.mkDerivation (finalAttrs: {
> [...]
> -      -i sys/unix/hints/macosx10.14
> +      -e 's,^endif   # QTDIR,endif   # QTDIR \
> +            QTDIR=${qt5.qtbase.dev},' \
> +      -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig,,' \
> +      -e 's,NHCFLAGS+=-DCOMPRESS[^ ]*,NHCFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
> +        -DCOMPRESS_EXTENSION=\\".gz\\",' \
> +      -i sys/unix/hints/macOS.500
>      sed -e '/define CHDIR/d' -i include/config.h

Font issue under X11 seems to stem from https://github.com/NetHack/NetHack/pull/923, removing `ENHANCED_SYMBOLS` fixes this.

```suggestion
    sed \
      -e '/define CHDIR/d' \
      -e '/define ENHANCED_SYMBOLS/d' \
      -i include/config.h
```
