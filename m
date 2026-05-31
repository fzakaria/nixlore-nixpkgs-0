From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sushi: patch to use host gjs, set strictDeps
Date: Sun, 31 May 2026 12:11:31 +0000
Message-ID: <526178.rc3330184400@nixpkgs.nixlore.dev>
In-Reply-To: <526178.patch.213d934e3767@nixpkgs.nixlore.dev>
References: <526178@nixpkgs.nixlore.dev> <526178.patch.213d934e3767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526178#discussion_r3330184400
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>      meson
>      ninja
>      gettext
> +    gjs # provides gjs-console at build time

It is only used for finding runtime gjs so it does not make much sense to put it to `nativeBuildInputs`:

https://github.com/GNOME/sushi/blob/fcac9ea13f374a879ce2b6abf7496f3c9fa084ef/meson.build#L33
https://github.com/GNOME/sushi/blob/fcac9ea13f374a879ce2b6abf7496f3c9fa084ef/src/meson.build#L30
https://github.com/GNOME/sushi/blob/fcac9ea13f374a879ce2b6abf7496f3c9fa084ef/src/sushi.in#L1
https://github.com/GNOME/sushi/blob/fcac9ea13f374a879ce2b6abf7496f3c9fa084ef/src/org.gnome.NautilusPreviewer.in#L1
