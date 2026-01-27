From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: init hook (also migrate fonts as proof of concept)
Date: Tue, 27 Jan 2026 20:53:32 +0000
Message-ID: <484477.rc2733788919@nixpkgs.nixlore.dev>
In-Reply-To: <484477.rc2733739971@nixpkgs.nixlore.dev>
References: <484477@nixpkgs.nixlore.dev> <484477.rc2733739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484477#discussion_r2733788919
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -0,0 +1,51 @@
> [...]
> +        installFont 'bdf' "$out/share/fonts/misc"
> +        installFont 'otb' "$out/share/fonts/misc"
> +        installFont 'psf' "$out/share/consolefonts"
> +
> +        if [ -n "${webfont-}" ]; then
> +            installFont 'woff' "$webfont/share/fonts/woff"
> +            installFont 'woff2' "$webfont/share/fonts/woff2"
> +        fi

do you mean in the example comment, or where? at the line you left the note i don't see any issue. EDIT: OH, i see now, also i put install at 644 after all again, seems like people are inconsistent with it for fonts but 644 is much more common overall
