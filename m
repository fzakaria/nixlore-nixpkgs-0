From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: gappsWrapperArgs remove XDG_ICON_DIRS
Date: Wed, 07 Oct 2026 10:54:07 +0000
Message-ID: <570791.rc4206012011@nixpkgs.nixlore.dev>
In-Reply-To: <570791.rc4204505954@nixpkgs.nixlore.dev>
References: <570791@nixpkgs.nixlore.dev> <570791.rc4204505954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570791#discussion_r4206012011
X-GitHub-Login: SkohTV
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

Seems like it was removed as a dependency in `1.0.0-beta.6.3.1`
https://gitlab.zrythm.org/zrythm/zrythm/-/blob/master/CHANGELOG-old.v1.md?plain=1#L200

I'll go ahead and delete the whole `prefix` line
