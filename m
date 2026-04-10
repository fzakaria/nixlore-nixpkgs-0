From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 10 Apr 2026 18:12:44 +0000
Message-ID: <507728.rc3066001891@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3066001891
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -85,6 +87,84 @@ let
> [...]
> +                  ;;
> +              esac
> +            done
> +
> +        for bin in ${binaryName} chrome_crashpad_handler chrome-sandbox; do
> +          [ -f "$app_dir/$bin" ] || continue
> +          chmod +x "$app_dir/$bin"
> +          patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$app_dir/$bin"

It seems like we are patchelf-ing the binary, but it is linked to a bunch of libraries that can't be resolved without something like nix-ld.

```
$ ldd ~/.config/discorddevelopment/app-0.0.239/DiscordDevelopment
	linux-vdso.so.1 (0x00007efc9dc7d000)
	libffmpeg.so => /home/scrumplex/.config/discorddevelopment/app-0.0.239/libffmpeg.so (0x00007efc92200000)
	libdl.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libdl.so.2 (0x00007efc9dc70000)
	libpthread.so.0 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libpthread.so.0 (0x00007efc9dc6b000)
	libglib-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found
	libgio-2.0.so.0 => not found
	libnspr4.so => not found
	libnss3.so => not found
	libnssutil3.so => not found
	libsmime3.so => not found
	libdbus-1.so.3 => not found
	libatk-1.0.so.0 => not found
	libatk-bridge-2.0.so.0 => not found
	libcairo.so.2 => not found
	libgtk-3.so.0 => not found
	libpango-1.0.so.0 => not found
	libX11.so.6 => not found
	libXcomposite.so.1 => not found
	libXdamage.so.1 => not found
	libXext.so.6 => not found
	libXfixes.so.3 => not found
	libXrandr.so.2 => not found
	libgbm.so.1 => not found
	libexpat.so.1 => not found
	libxcb.so.1 => not found
	libxkbcommon.so.0 => not found
	libudev.so.1 => not found
	libasound.so.2 => not found
	libatspi.so.0 => not found
	libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007efc92508000)
	libgcc_s.so.1 => /nix/store/vpxblivamvic1p5r5zny934jvg33m50r-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x00007efc9dc32000)
	libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007efc91e00000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007efc9dc7f000)
```

We either need a FHSenv or we need to change the approach here.

I thought maybe we could run the bootstrap within a FOD, but that would make updating these packages a hassle, as the final hash wouldn't be predictable using a simple prefetch anymore.
