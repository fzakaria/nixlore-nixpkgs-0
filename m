From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojave-gtk-theme: reinit at 2024-11-15
Date: Wed, 30 Sep 2026 12:33:35 +0000
Message-ID: <568456.rc4144594682@nixpkgs.nixlore.dev>
In-Reply-To: <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
References: <568456@nixpkgs.nixlore.dev> <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568456#discussion_r4144594682
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +        src/assets/metacity-1/render-assets.sh \
> +        src/assets/xfwm4/render-assets.sh
> +      do
> +        patchShebangs $f
> +        substituteInPlace $f \
> +          --replace-fail /usr/bin/inkscape ${inkscape}/bin/inkscape \
> +          --replace-fail /usr/bin/optipng ${optipng}/bin/optipng
> +      done

Doesn't `patchShebangs` work on directories? Anyway, this hardcoded list of scripts is bad, and the `/usr/bin` rewriting should be discovered automatically, and then it doesn't need to point at `inkscape` / `optipng`'s absolute paths, since they'll be in `nativeBuildInputs` and therefore on the `PATH` during the build
