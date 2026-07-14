From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Tue, 14 Jul 2026 14:48:56 +0000
Message-ID: <538579.rc3580039048@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r3580039048
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  # `--chdir $out` makes the app resolve its SystemData/SystemSettings/Menus/
> +  # Fonts relative paths at runtime. The hicolor icon is installed alongside
> +  # the .desktop that the `copyDesktopItems` hook flattens into
> +  # $out/share/applications during this same postInstall phase.
> +  postInstall = ''
> +    makeBinaryWrapper "$out/PicaSim" "$out/bin/picasim" --chdir "$out"
> +    install -Dm0644 $src/resources/IconFull.png $out/share/icons/hicolor/512x512/apps/picasim.png
> +  '';

This should part of `installPhase`
