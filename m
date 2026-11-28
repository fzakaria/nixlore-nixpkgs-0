From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Sat, 28 Nov 2026 11:32:37 +0000
Message-ID: <579758.rc4726796737@nixpkgs.nixlore.dev>
In-Reply-To: <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev> <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#discussion_r4726796737
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -175,14 +171,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    '';
>  
> -  # error: failed to run custom build command for `Dorion v6.5.3 (/build/source/src-tauri)`
> -  # Permission denied (os error 13)
> -  doCheck = false;
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf --add-rpath "${cefPath}:$out/bin" "$out/bin/.Dorion-wrapped"
> +  '';

Dorion's own code also dlopens libraries, so `libxkbcommon` and `libx11` are needed after all. Without `libxkbcommon-x11.so.0`, which winit loads through `xkbcommon-dl`, it panics at startup (`x11.rs:59`). The binary also references `libxkbcommon.so.0`, `libX11.so.6`, `libX11-xcb.so.1`, `libXi.so.6` and `libwayland-client.so.0`.

The current `postFixup` is redundant, since the linker wrapper already adds `cef-path` to the runpath and `$out/bin` has no libraries. With the following instead, plus the four new function arguments, the window opens.

```suggestion
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    # Dlopened by Rust dependencies such as winit and x11-dl.
    patchelf --add-rpath "${
      lib.makeLibraryPath [
        libxkbcommon
        libx11
        libxi
        wayland
      ]
    }" "$out/bin/.Dorion-wrapped"
  '';
```
