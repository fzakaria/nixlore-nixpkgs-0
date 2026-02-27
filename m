From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: init hook (also migrate fonts as proof of concept)
Date: Fri, 27 Feb 2026 17:40:23 +0000
Message-ID: <484477.rc2865457379@nixpkgs.nixlore.dev>
In-Reply-To: <484477.patch.ed2072a5206e@nixpkgs.nixlore.dev>
References: <484477@nixpkgs.nixlore.dev> <484477.patch.ed2072a5206e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484477#discussion_r2865457379
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -0,0 +1,51 @@
> [...]
> +
> +installFonts() {
> +    if [ "${dontInstallFonts-}" == 1 ]; then return; fi
> +
> +    installFont 'ttf' "$out/share/fonts/truetype"
> +    installFont 'ttc' "$out/share/fonts/truetype"
> +    installFont 'otf' "$out/share/fonts/opentype"
> +    installFont 'svg' "$out/share/fonts/svg"

This seems to pull in many non-fonts, for example in emoji and symbol fonts.
