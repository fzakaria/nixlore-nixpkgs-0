From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Sun, 31 May 2026 09:59:35 +0000
Message-ID: <526191.rc3330026719@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3329602031@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3329602031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3330026719
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas/
> +
> +    install -Dm444 $src/data/icons/xyz.timtimtim.Losange.svg -t $out/share/icons/hicolor/scalable/apps/
> +    install -Dm444 $src/data/xyz.timtimtim.Losange.desktop -t $out/share/applications/
> +    install -Dm444 $src/data/xyz.timtimtim.Losange.metainfo.xml -t $out/share/metainfo/
> +
> +    substituteInPlace $out/share/applications/xyz.timtimtim.Losange.desktop \
> +      --replace-fail "Exec=sh -c \"/usr/bin/losange -o '%u'\"" "Exec=losange"

Losange uses `-o` for opening URLs which fails when no arg is given but works when empty string is passed as arg. In other words, `losange -o` fails to launch but `losange -o ''` works as it simply ignores the empty string.

This is why upstream was using a shell wrapper in its `Exec` field: `sh -c "/usr/bin/losange -o '%u'"` wrapper.

I've updated the derivation to match upstream: `sh -c "losange -o '%u'"` .

You can test that everything works by going to https://stremio-addons.com/ and clicking install on any addon, it should open in Losange as expected.
