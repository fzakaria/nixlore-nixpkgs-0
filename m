From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sat, 24 Jan 2026 23:57:47 +0000
Message-ID: <483493.rc2724715730@nixpkgs.nixlore.dev>
In-Reply-To: <483493.rc2724694911@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.rc2724694911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2724715730
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      find -iname __MACOSX -type d -print0 | xargs -0 rm -rf
> +
> +      find -iname '*.ttf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/truetype
> +      find -iname '*.ttc' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/truetype
> +      find -iname '*.otf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/opentype
> +      find -iname '*.bdf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +      find -iname '*.otb' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +      find -iname '*.psf' -print0 | xargs -0 -r install -m644 -D -t $out/share/consolefonts

ooooh I see the concept, I guess the same could go for the other phase defaults. I will see what I can do.
