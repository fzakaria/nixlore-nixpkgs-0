From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: resolve missing i18n on Darwin
Date: Tue, 08 Sep 2026 11:48:01 +0000
Message-ID: <560503.rc3957558204@nixpkgs.nixlore.dev>
In-Reply-To: <560503.rc3944486601@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev> <560503.rc3944486601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503#discussion_r3957558204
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

I can understand that stance and from the further investigation I did today, it seems like this is something that only Darwin (knock on wood) should face but potentially Unix systems too.

 `glibc` on Linux provides `libintl`, `gettext` etc where as neither of the **2** APIs Darwin provides nor it's `libSystem` provide anything fulfills the libintl requirement leading to this problem specifically on Darwin at the moment.
