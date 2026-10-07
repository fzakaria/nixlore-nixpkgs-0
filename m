From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: gappsWrapperArgs remove XDG_ICON_DIRS
Date: Wed, 07 Oct 2026 08:05:04 +0000
Message-ID: <570791.rc4204505954@nixpkgs.nixlore.dev>
In-Reply-To: <570791.patch.32359f1ce891@nixpkgs.nixlore.dev>
References: <570791@nixpkgs.nixlore.dev> <570791.patch.32359f1ce891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570791#discussion_r4204505954
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
> @@ -201,7 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
>    preFixup = ''
>      gappsWrapperArgs+=(
>        --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/zrythm-${finalAttrs.version}/glib-2.0/schemas/"
> -      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${kdePackages.breeze-icons}/share"
> +      --prefix XDG_DATA_DIRS : "${kdePackages.breeze-icons}/share"

Do we need to include the breeze icons? Zrythm seems to be using its own icon theme and I don't see a way to change that in the Preferences.
