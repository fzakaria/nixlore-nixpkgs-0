From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sat, 24 Jan 2026 23:24:38 +0000
Message-ID: <483493.rc2724699092@nixpkgs.nixlore.dev>
In-Reply-To: <483493.rc2724695767@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.rc2724695767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2724699092
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      find -iname '*.bdf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +      find -iname '*.otb' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +      find -iname '*.psf' -print0 | xargs -0 -r install -m644 -D -t $out/share/consolefonts
> +
> +      ${lib.optionalString installWebfonts ''
> +        find -iname '*.woff' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/woff
> +        find -iname '*.woff2' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/woff2
> +      ''}

oh that is interesting! I do like it, but I don't have a particular reason one way or the other so I could be convinced either way on the implementation. As long as we have some kind of handling for webfonts I feel like we'll be fine.
