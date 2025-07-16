From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix build failure
Date: Wed, 16 Jul 2025 21:19:06 +0000
Message-ID: <425879.rc2211633358@nixpkgs.nixlore.dev>
In-Reply-To: <425879.rc2211542765@nixpkgs.nixlore.dev>
References: <425879@nixpkgs.nixlore.dev> <425879.rc2211542765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425879#discussion_r2211633358
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readstat/package.nix b/pkgs/by-name/re/readstat/package.nix
> @@ -36,12 +45,9 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook
> +    libtool
>    ];
>  
> -  buildInputs = [ libiconv ];
> -
> -  enableParallelBuilding = true;
> -

> I was not asking for restoring it, I don't even know why it is required. I was merely asking the reasons why it was removed.

re: libiconv, the boilerplate supplied by autoconf apparently required gettext and libiconv, but those features were never actually used. Since I removed teh requirement on gettext (in the patch), libiconv came away with it.
