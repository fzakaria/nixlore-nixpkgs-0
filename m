From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Allow building without windowing protocols
Date: Mon, 10 Nov 2025 10:59:05 +0000
Message-ID: <460307.rc2509955684@nixpkgs.nixlore.dev>
In-Reply-To: <460307.patch.a66eda860aa4@nixpkgs.nixlore.dev>
References: <460307@nixpkgs.nixlore.dev> <460307.patch.a66eda860aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460307#discussion_r2509955684
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -168,6 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SDL_WAYLAND_LIBDECOR" libdecorSupport)
>      (lib.cmakeBool "SDL_X11" x11Support)
>  
> +    (lib.cmakeBool "SDL_UNIX_CONSOLE_BUILD" (!(x11Support || waylandSupport)))

It may make sense to make this conditional this similar to upstream:
```suggestion
    (lib.cmakeBool "SDL_UNIX_CONSOLE_BUILD" (stdenv.hostPlatform.isUnix && !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAndroid) && !(x11Support || waylandSupport)))
```

Currently the flag is just ignored on those platforms, so i won't block on this. But having an ignored flag doesn't feel great...

It complains:
```
sdl3> CMake Warning:
sdl3>   Manually-specified variables were not used by the project:
sdl3>
sdl3>     CMAKE_CXX_COMPILER
sdl3>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
sdl3>     CMAKE_POLICY_DEFAULT_CMP0025
sdl3>     SDL_TRAY_DUMMY
sdl3>     SDL_UNIX_CONSOLE_BUILD
```

Though i also guess the linux build ignores the flag if x11or wayland is enabled.

Maybe instead:
```nix
...
]
++ lib.optionals (stdenv.hostPlatform.isUnix && !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAndroid) && !(x11Support || waylandSupport)) [
  (lib.cmakeBool "SDL_UNIX_CONSOLE_BUILD" true)
]
```

This would have the side effect of also not causing a mass-rebuild, thus not needing to go to staging.
