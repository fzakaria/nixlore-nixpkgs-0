From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 30 Jan 2026 22:10:17 +0000
Message-ID: <482846.rc2748173901@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2748173901
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +                "orig_icon_data.isValid() && orig_icon_data.metaType().id() == QMetaType::QPixmap" \
> +      --replace "icon_data.isValid() && icon_data.type() == QVariant::Pixmap" \
> +                "icon_data.isValid() && icon_data.metaType().id() == QMetaType::QPixmap"
> +  '';
> +
> +  postInstall = "
> +    install -Dm444 $src/dist/72-citron-input.rules $out/lib/udev/rules.d/72-citron-input.rules
> +    ";

Stylistic nit:


```suggestion
  postInstall = ''
    install -Dm444 $src/dist/72-citron-input.rules $out/lib/udev/rules.d/72-citron-input.rules
  '';
```
