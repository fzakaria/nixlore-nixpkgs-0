From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Fri, 24 Apr 2026 10:22:55 +0000
Message-ID: <512556.rc3137055318@nixpkgs.nixlore.dev>
In-Reply-To: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3137055318
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
> @@ -24,17 +28,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    gtk-mac-integration-gtk3
> +    adwaita-icon-theme
> +    gnome-themes-extra
>    ];
> +
> +  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    gappsWrapperArgs+=(
> +      --set GTK_THEME "Adwaita"

BTW I don't think it is correct to do so - some users would like to keep using their default GTK_THEME.
