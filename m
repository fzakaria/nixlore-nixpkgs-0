From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: resolve missing i18n on Darwin
Date: Mon, 07 Sep 2026 09:58:37 +0000
Message-ID: <560503.rc3948592417@nixpkgs.nixlore.dev>
In-Reply-To: <560503.rc3944486601@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev> <560503.rc3944486601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503#discussion_r3948592417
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

I think we're treating the symptom and not the problem regardless, at least until/unless we understand why `libintl.h` is available on x86_64-linux and not aarch64-darwin. Given that, my inclination is to limit the blast radius of any change as much as possible, which means restricting the change to where we know it's necessary.

That said, I do wonder about adding a check (possibly in `preConfigure`, possibly in `installCheck`, possibly in `passthru.tests`) for this scenario, so we have a chance to spot the problem at build time rather than waiting for it to bite someone.
