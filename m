From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: init hook (also migrate fonts as proof of concept)
Date: Fri, 27 Feb 2026 18:55:09 +0000
Message-ID: <484477.rc2865734290@nixpkgs.nixlore.dev>
In-Reply-To: <484477.rc2865457379@nixpkgs.nixlore.dev>
References: <484477@nixpkgs.nixlore.dev> <484477.rc2865457379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484477#discussion_r2865734290
X-GitHub-Login: pancaek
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

ah, yeah, true. I'll remove svg then, the one font that uses it can put something in `postInstall`
