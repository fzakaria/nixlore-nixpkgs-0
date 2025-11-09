From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 4.5.3 -> 4.5.4, use release config
Date: Sun, 09 Nov 2025 15:41:38 +0000
Message-ID: <459773.rc2508127835@nixpkgs.nixlore.dev>
In-Reply-To: <459773.patch.e353d376026c@nixpkgs.nixlore.dev>
References: <459773@nixpkgs.nixlore.dev> <459773.patch.e353d376026c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459773#discussion_r2508127835
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -146,68 +146,61 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> -    "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
> +    (lib.cmakeBool "WITH_GHOST_WAYLAND" true)
> +    (lib.cmakeBool "WITH_GHOST_WAYLAND_DBUS" true)
> +    (lib.cmakeBool "WITH_GHOST_WAYLAND_DYNLOAD" false)
> +    (lib.cmakeBool "WITH_GHOST_WAYLAND_LIBDECOR" true)
>    ]
> -  ++ lib.optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS=" # Clang doesn't support "-export-dynamic"
> +  ++ lib.optional stdenv.cc.isClang (lib.cmakeFeature "PYTHON_LINKFLAGS" "") # Clang doesn't support "-export-dynamic"

```suggestion
  ++ lib.optionals stdenv.cc.isClang [ (lib.cmakeFeature "PYTHON_LINKFLAGS" "") ]# Clang doesn't support "-export-dynamic"
```
