From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 21:52:24 +0000
Message-ID: <526191.rc3352153958@nixpkgs.nixlore.dev>
In-Reply-To: <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3352153958
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm444 $src/data/xyz.timtimtim.Losange.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas/
> +    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas/
> +
> +    install -Dm444 $src/data/icons/xyz.timtimtim.Losange.svg -t $out/share/icons/hicolor/scalable/apps/
> +    install -Dm444 $src/data/xyz.timtimtim.Losange.desktop -t $out/share/applications/
> +    install -Dm444 $src/data/xyz.timtimtim.Losange.metainfo.xml -t $out/share/metainfo/

Please don't copy/install directly from `$src` as this makes potential patches / `patchPhase` ineffective for those files.
