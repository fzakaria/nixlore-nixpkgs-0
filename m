From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 11 Aug 2025 17:45:46 +0000
Message-ID: <430772.rc2267541415@nixpkgs.nixlore.dev>
In-Reply-To: <430772.rc2266016816@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.rc2266016816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2267541415
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -84,6 +84,16 @@ stdenv.mkDerivation {
>      mkdir -p $out/bin
>      ln -s $out/lib/ycmd/ycmd/__main__.py $out/bin/ycmd
>  
> +    ## Work-around CMake/Nix naming of `.so` output
> +    ln -s $out/lib/ycmd/ycm_core.cpython-[[:digit:]-][^[:space:]]*-gnu.so $out/lib/ycmd/ycm_core.so

To clarify I got this correct, the `.so` extension on Darwin doesn't exist?

Also, because in the past I've hit oddness with MacOS Bash being not as _fresh_, it might be wise to have someone confirm the other path expansion/pattern stuff works.

---

**Edit** looks like around line `82` is also targeting `.so` extensions;

```
    cp -r ycmd/ CORE_VERSION *.so* *.dylib* $out/lib/ycmd/
```

...  I am not sure what'd `cp` would make of that on Darwin devices if no `.so` files resulted from that glob expansion.  But as the line pre-dates my involvement I'm hesitant to try and fix what may not be broken.
