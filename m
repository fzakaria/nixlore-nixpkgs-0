From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Fri, 27 Nov 2026 15:04:50 +0000
Message-ID: <579758.rc4720939093@nixpkgs.nixlore.dev>
In-Reply-To: <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev> <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#discussion_r4720939093
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -175,14 +222,50 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +        nspr
> +        nss
> +        pango
> +        udev
> +        libpulseaudio
> +      ]
> +    }:${cefPath}:$out/bin" "$out/bin/.Dorion-wrapped"
> +  '';

Most of this can be dropped:

- `libcef.so` in `cefPath` already has cef-binary's runpath. The override only replaces `postInstall`, which runs after cef-binary's `installPhase` has patched `Release/libcef.so`.
- A runpath only applies to the file it is set on. The executable's `DT_RUNPATH` isn't used for `libcef.so`'s dependencies or `dlopen` calls, so these entries don't reach CEF.
- `glib-networking/lib` contains no libraries. `wrapGAppsHook4` already sets `GIO_EXTRA_MODULES`.
- `libayatana-appindicator` is hardcoded by absolute path in `postPatch`.
- `cefPath` inside `makeLibraryPath` becomes `${cefPath}/lib`, which doesn't exist.
- `libpulse.so.0` is dlopened from `libcef.so`, so the `libpulseaudio` entry shouldn't take effect. How was it verified? #592714 adds it to cef-binary instead.

```suggestion
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    patchelf --add-rpath "${cefPath}:$out/bin" "$out/bin/.Dorion-wrapped"
  '';
```
