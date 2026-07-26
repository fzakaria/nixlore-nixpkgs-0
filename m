From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 26 Jul 2026 16:07:08 +0000
Message-ID: <538223.rc3652885356@nixpkgs.nixlore.dev>
In-Reply-To: <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3652885356
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,39 +25,50 @@ let
> [...]
> 
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +      --set QT_QPA_PLATFORM xcb
> +      --set SDL_VIDEODRIVER x11
> +    )
> +  '';

IMO fixup should go after the postInstall section, as it comes after it in phase order
