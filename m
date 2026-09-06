From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: resolve missing i18n on Darwin
Date: Sun, 06 Sep 2026 15:57:02 +0000
Message-ID: <560503.rc3944486601@nixpkgs.nixlore.dev>
In-Reply-To: <560503.patch.b1302744a976@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev> <560503.patch.b1302744a976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503#discussion_r3944486601
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -206,7 +207,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals withLibsecret [
>      glib
>      libsecret
> -  ];
> +  ]
> +  # git's ./configure disables NLS unless it finds libintl.h, this is explicit across supported platforms
> +  ++ lib.optionals nlsSupport [ libintl ];

Gate this on Darwin as well? These files are included on x86_64-linux at least, so I don't see a need to add the dependency unnecessarily.

(I'm also a bit dubious about using `lib.optionals` with a singleton list, but that's clearly the existing style.)
