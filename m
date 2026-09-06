From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: resolve missing i18n on Darwin
Date: Sun, 06 Sep 2026 22:30:58 +0000
Message-ID: <560503.rc3945467861@nixpkgs.nixlore.dev>
In-Reply-To: <560503.rc3944486601@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev> <560503.rc3944486601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503#discussion_r3945467861
X-GitHub-Login: kashw2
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

My concern with guarding on `isDarwin` is that this issue re-emerges on another platform that we don't know about and that we're treating the symptom but not the issue.

I had considered adding a `libintl != null` to try and prevent the mass Linux rebuild for something that isn't an issue on that platform but I thought it might be a bit more 'correct' to try and fix and prevent it from coming back after another update. Wdyt?
