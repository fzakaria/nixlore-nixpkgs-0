From: "FerranAD" <FerranAD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reqable: add wrapGAppsHook3 to fix GSettings runtime error
Date: Wed, 04 Feb 2026 10:57:47 +0000
Message-ID: <484793.rc2763409844@nixpkgs.nixlore.dev>
In-Reply-To: <484793.rc2750494006@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev> <484793.rc2750494006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793#discussion_r2763409844
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
> @@ -76,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir $out/bin
>      makeWrapper $out/share/reqable/reqable $out/bin/reqable \
>        --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \

I tested and this does not work since `WrapGAppsHook` looks for executables only in `out/bin/` and  `out/libexec/`, see [https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/#ssec-gnome-hooks](https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/#ssec-gnome-hooks).

The closest I could figure out to the suggested change is using `makeBinaryWrapper`:

```suggestion
    makeBinaryWrapper $out/share/reqable/reqable $out/bin/reqable
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "$out/share/reqable/lib"
    )
```

Or `makeWrapper`:

```suggestion
    makeWrapper $out/share/reqable/reqable $out/bin/reqable
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "$out/share/reqable/lib"
    )
```

Or just using a symlink:

```suggestion
    ln -s $out/share/reqable/reqable $out/bin/reqable
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "$out/share/reqable/lib"
    )
```

Tested all three options and they do work, please let me know which one is preferred.
