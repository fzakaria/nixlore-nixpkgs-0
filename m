From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: clean up expression and add longDescription
Date: Wed, 26 Aug 2026 08:33:37 +0000
Message-ID: <556616.rc3860985927@nixpkgs.nixlore.dev>
In-Reply-To: <556616.rc3859737453@nixpkgs.nixlore.dev>
References: <556616@nixpkgs.nixlore.dev> <556616.rc3859737453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556616#discussion_r3860985927
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
> @@ -34,8 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
>  
> -  cargoDepsName = finalAttrs.pname;
> -
> +  # Upstream's .cargo/config.toml sets Windows MSVC linkers and
> +  # -Ctarget-cpu=x86-64-v3, which would override nixpkgs' baseline x86_64.

On Linux, Zed resolves GPUI graphics dynamic loading by patching libGL, vulkan-loader, and wayland into the binary's RPATH with patchelf (lib.makeLibraryPath), which we already have in GitComet's postFixup:

```
patchelf $out/bin/gitcomet --add-rpath ${
  lib.makeLibraryPath [
    libGL
    vulkan-loader
    wayland
  ]
}
```
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gi/gitcomet/package.nix#L94

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ze/zed-editor/package.nix#L222

For macOS (Darwin), Zed handles GPUI's Metal shader compilation by passing the runtime shader feature since Xcode's metal compiler isn't available in Nix sandboxes:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ze/zed-editor/package.nix#L188

```
buildFeatures = [ "ui-gpui" "gix" ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "gpui_platform/runtime_shaders" ];
```

We can adopt that same runtime shader flag alongside Apple's SDK frameworks (Metal, AppKit) once we look into adding Darwin support for GitComet in a dedicated follow-up PR, especially so someone with a macOS machine can test it in accordance with Nixpkgs policy.
