From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Wed, 15 Jul 2026 06:08:57 +0000
Message-ID: <538579.rc3584869670@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r3584869670
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cmake --install . --prefix "$out"
> +    runHook postInstall
> +    makeBinaryWrapper "$out/PicaSim" "$out/bin/picasim" --chdir "$out"
> +    install -Dm0644 $src/resources/IconFull.png $out/share/icons/hicolor/512x512/apps/picasim.png
> +  '';

Install files to `$out/opt/PicSim`.

```suggestion
  installPhase = ''
    runHook preInstall

    cmake --install . --prefix "$out/opt/PicaSim"

    makeBinaryWrapper "$out/opt/PicaSim/PicaSim" "$out/bin/picasim" \
      --chdir "$out/opt/PicaSim" \
      --set SDL_VIDEODRIVER x11 # No native wayland support

    install -Dm0644 $src/resources/IconFull.png $out/share/icons/hicolor/512x512/apps/picasim.png

    runHook postInstall
  '';
```
