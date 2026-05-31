From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: provide a default installPhase
Date: Sun, 31 May 2026 22:56:40 +0000
Message-ID: <526518.rc3331059509@nixpkgs.nixlore.dev>
In-Reply-To: <526518.rc3330996205@nixpkgs.nixlore.dev>
References: <526518@nixpkgs.nixlore.dev> <526518.rc3330996205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526518#discussion_r3331059509
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -22,6 +22,14 @@
> [...]
> +# Default installPhase so font packages needn't hand-write one just to skip
> +# stdenv's `make install` (font sources often ship a Makefile with no install
> +# target). Must be a variable, not a function: stdenv defines installPhase()
> +# after setup hooks load. The -z guard lets a package's own installPhase win.
> +if [ -z "${installPhase:-}" ]; then
> +  installPhase=$'runHook preInstall\nrunHook postInstall'
> +fi
> +

Actually checking all affected fonts, only lklug-sinhala have `make install` taget and we should use our installFonts phase instead in this case:
```sh
install -m 755 -d $(DESTDIR)/usr/share/fonts/truetype/$(DIST)
install -m 644 $(FONT).ttf $(DESTDIR)/usr/share/fonts/truetype/$(DIST)
```
So I don't think we even want any workaround at all: `make` still runs as expected in buildPhase and for fonts we want either default installFonts behaviour or installFonts + custom specified inside package installPhase
