From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Tue, 27 Jan 2026 09:23:44 +0000
Message-ID: <483493.rc2731054801@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2731054801
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +          find -iname '*.bdf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +          find -iname '*.otb' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
> +          find -iname '*.psf' -print0 | xargs -0 -r install -m644 -D -t $out/share/consolefonts
> +
> +          ${lib.optionalString installWebfonts ''
> +            find -iname '*.woff' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff
> +            find -iname '*.woff2' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff2
> +          ''}

This could be made into a hook so that we can make use of it in more complex builder, like first building it with fonttools and intalling it with this logic.
