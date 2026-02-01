From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Sun, 01 Feb 2026 21:29:57 +0000
Message-ID: <482846.rc2751986671@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2748175341@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2748175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2751986671
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    # --- Fix Qt 6 deprecation of QVariant::type() ---
> +
> +    substituteInPlace src/citron/game_list.cpp \
> +      --replace "orig_icon_data.isValid() && orig_icon_data.type() == QVariant::Pixmap" \
> +                "orig_icon_data.isValid() && orig_icon_data.metaType().id() == QMetaType::QPixmap" \
> +      --replace "icon_data.isValid() && icon_data.type() == QVariant::Pixmap" \
> +                "icon_data.isValid() && icon_data.metaType().id() == QMetaType::QPixmap"
> +  '';

These are all changes related to Qt 6.10, I'd strongly encourage having them in a single `.patch` file.

If you insist on using `substituteInPlace` then you should use `--replace-fail` as `--replace` is deprecated:

https://github.com/NixOS/nixpkgs/blob/316b15b3302e28da62d2bd78f006ade0e6873560/pkgs/stdenv/generic/setup.sh#L1026
