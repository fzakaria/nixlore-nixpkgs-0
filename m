From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Tue, 12 May 2026 03:43:54 +0000
Message-ID: <519226.rc3223550119@nixpkgs.nixlore.dev>
In-Reply-To: <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3223550119
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    makeWrapper '${lib.getExe electron}' $out/bin/losslesscut \
> +      --set-default ELECTRON_IS_DEV 0 \
> +      --add-flags $out/share/losslesscut/app.asar \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +
> +    for size in 16 24 32 48 64 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      magick src/renderer/src/icon.svg -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/${finalAttrs.pname}.png

```suggestion
      magick src/renderer/src/icon.svg -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/losslesscut.png
```
