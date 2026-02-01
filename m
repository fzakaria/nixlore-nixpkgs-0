From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Sun, 01 Feb 2026 09:35:38 +0000
Message-ID: <482846.rc2750852838@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2748175341@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2748175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2750852838
X-GitHub-Login: samemrecebi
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

This is a small one, i would rater not.
