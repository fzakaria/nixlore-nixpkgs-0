From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Thu, 21 May 2026 11:24:17 +0000
Message-ID: <522397.rc3280768839@nixpkgs.nixlore.dev>
In-Reply-To: <522397.rc3277869376@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev> <522397.rc3277869376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#discussion_r3280768839
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -892,6 +892,11 @@ in
>      buildFlags = [ "--without-imlib2-config" ];
>    };
>  
> +  prawn-gmagick = attrs: {
> +    buildInputs = [ graphicsmagick ];
> +    nativeBuildInputs = [ pkg-config ];
> +  };
> +

Yes — I verified by reverting just the `gem-config` hunk and rebuilding:
```
image.c:3:10: fatal error: wand/magick_wand.h: No such file or directory
    3 | #include <wand/magick_wand.h>
```
The C extension's `extconf.rb` calls `pkg_check_modules('GraphicsMagick')`, so it needs `pkg-config` in `nativeBuildInputs` and `graphicsmagick` in `buildInputs` at gem-build time — same pattern used for `rmagick`, `rszr`, etc.

On the ordering: the two commits in this PR are intentionally split — `ruby/gem-config: add prawn-gmagick` lands first because the second commit (which adds the gem to the bundle) only builds once the gem-config entry exists. The `gem-config` change is reusable by any future package depending on `prawn-gmagick`, which is why I kept it as its own commit. Happy to squash if you'd prefer.
