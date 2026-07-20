From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Mon, 20 Jul 2026 07:12:55 +0000
Message-ID: <541119.rc3612552914@nixpkgs.nixlore.dev>
In-Reply-To: <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3612552914
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    install -Dm444 frame-app/resources/app-icons/64x64.png \
> +      $out/share/icons/hicolor/64x64/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/128x128.png \
> +      $out/share/icons/hicolor/128x128/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/128x128@2x.png \
> +      $out/share/icons/hicolor/256x256/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/icon.png \
> +      $out/share/icons/hicolor/512x512/apps/frame.png

```suggestion
for size file in \
  32 32x32.png \
  64 64x64.png \
  128 128x128.png \
  256 128x128@2x.png \
  512 icon.png
do
  install -Dm444 "frame-app/resources/app-icons/$file" \
    "$out/share/icons/hicolor/${size}x${size}/apps/frame.png"
done
```
This is obviously a nitpick, but this may be done using a simple for loop.
