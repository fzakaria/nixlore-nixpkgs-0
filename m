From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sieve-editor-gui: add darwin support, 0.6.1-unstable-{2024-01-06 -> 2025-03-12}
Date: Sun, 31 Aug 2025 14:54:56 +0000
Message-ID: <426349.rc2312502192@nixpkgs.nixlore.dev>
In-Reply-To: <426349.patch.44cd52cc3144@nixpkgs.nixlore.dev>
References: <426349@nixpkgs.nixlore.dev> <426349.patch.44cd52cc3144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426349#discussion_r2312502192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -1,42 +1,71 @@
> [...]
> +      install -D $out/electron/resources/libs/icons/linux.png $out/share/icons/hicolor/64x64/apps/sieve.png
> +
> +      makeWrapper ${lib.getExe electron} $out/bin/sieve-editor-gui \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +        --add-flags $out/electron/resources/main_esm.js
> +    ''}
> +
> +    ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''

```suggestion
  '' + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
```
