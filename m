From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Sun, 28 Jun 2026 07:18:42 +0000
Message-ID: <511270.rc3487510112@nixpkgs.nixlore.dev>
In-Reply-To: <511270.patch.e9feb05aafb3@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev> <511270.patch.e9feb05aafb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270#discussion_r3487510112
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
> @@ -67,6 +73,15 @@ let
> [...]
> +      # wrapProgram replaces the binary with a wrapper script, changing argv[0].
> +      # Symlinking data files into $out/bin/ ensures they are found correctly.
> +      for f in $out/lib/VESTA/*.ini $out/lib/VESTA/*.dat $out/lib/VESTA/asfdc; do
> +        ln -s $f $out/bin/$(basename $f)
> +      done
> +
> +      ln -s $out/lib/VESTA/img $out/bin/img
> +

I do not feel right to put nonexecutable things in `$out/bin`. If the executable is looking for files alongside the executable file, the correct way to fix should be to use `makeWrapper` to directly wrap it there:

```sh
makeWrapper $out/lib/VESTA/VESTA $out/bin/VESTA
```

See also https://github.com/NixOS/nixpkgs/pull/534201#issuecomment-4767944326.

However `wrapGappsHook` will make it a double wrapper, so you may want to set `dontWrapGApps = false` and use `gappsWrapperArgs` to make the wrapper. Notice that `gappsWrapperArgs` is only available in the fixup phase.
