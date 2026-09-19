From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: Supply the files referenced by the default config.jsonc
Date: Sat, 19 Sep 2026 20:28:46 +0000
Message-ID: <565031.rc4054609622@nixpkgs.nixlore.dev>
In-Reply-To: <565031.patch.643e93b9cd20@nixpkgs.nixlore.dev>
References: <565031@nixpkgs.nixlore.dev> <565031.patch.643e93b9cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565031#discussion_r4054609622
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -192,10 +192,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    cp $src/resources/custom_modules/power_menu.xml $out/etc/xdg/waybar/power_menu.xml
> +  ''
> +  + lib.optionalString withMediaPlayer ''
> +    cp $src/resources/custom_modules/mediaplayer.py $out/etc/xdg/waybar/waybar-mediaplayer.py
> +
> +    wrapProgram $out/etc/xdg/waybar/waybar-mediaplayer.py \
>        --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"

issue (blocking): two problems here. The rewritten config references `etc/xdg/waybar/mediaplayer.py`, but this installs `waybar-mediaplayer.py`, so the path in `config.jsonc` doesn't exist. And moving the script out of `$out/bin` takes it out of `wrapGAppsHook3`'s reach, so it loses `GI_TYPELIB_PATH` and dies with `ValueError: Namespace Playerctl not available`. Keeping it in `bin/` (which also preserves the existing `waybar-mediaplayer.py` entry point) and symlinking it under the name the config expects fixes both.

```suggestion
    cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer.py

    wrapProgram $out/bin/waybar-mediaplayer.py \
      --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"

    ln -s ../../../bin/waybar-mediaplayer.py $out/etc/xdg/waybar/mediaplayer.py
```

Checked: built with `withMediaPlayer = true`; both store paths in the rewritten `config.jsonc` resolve and `$out/etc/xdg/waybar/mediaplayer.py --help` prints usage. The PR head as-is fails with the `Playerctl` error above.
