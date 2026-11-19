From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Thu, 19 Nov 2026 03:24:09 +0000
Message-ID: <587981.rc4623940702@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4571888698@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4571888698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4623940702
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  postFixup = ''
> +    patchelf $out/bin/playit-gui --add-rpath ${
> +      lib.makeLibraryPath [
> +        vulkan-loader
> +        wayland
> +      ]
> +    }

I tried `autoPatchelfHook`. It builds, but it takes more machinery than the current two-line `postFixup`:
```nix
nativeBuildInputs = [ autoPatchelfHook copyDesktopItems ];
buildInputs = [ libxcb libxkbcommon glibc stdenv.cc.cc.lib ];
runtimeDependencies = [ vulkan-loader wayland ];
autoPatchelfFlags = [ "--keep-libc" ];
dontAutoPatchelf = true;
postFixup = ''
  autoPatchelf $out/bin/playit-gui
'';
```

The `stdenv.cc.cc.lib` and `--keep-libc` weren't obvious to me at first. I learned that `autoPatchelfHook` rewrites the runtime search path for all links instead of adding new ones. All playit binaries need `libgcc_s.so.1`, `libm.so.6`, and `libc.so.6` at runtime, so without these extras they failed to build or segfaulted. (I have limited understanding with this, so I might be wrong)

`dontAutoPatchelf` + the manual `autoPatchelf` are optional, but I wanted to avoid touching the CLI binaries.

I'd keep `postFixup`, but if `autoPatchelfHook` is a more idiomatic choice here, I'm happy to apply it.
