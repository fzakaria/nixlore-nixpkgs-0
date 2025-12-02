From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Tue, 02 Dec 2025 14:57:08 +0000
Message-ID: <461699.rc2581561993@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2581561993
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
> @@ -1,50 +1,15 @@
> [...]
> -      do
> -          if [ -e "$script" ]; then
> -              replaceProgram "$script"
> -          fi
> -      done
> -    '';
> -  }
> +  paths = [ unwrapped ] ++ mods;

Sorry, I missed this before, but this wrapper won't quite do what we want.

We set `PREFIX` to `$out` at CDDA compile time, which means the base path is baked into the executable, and even if we put the executable in a symlink forest, it will look for assets in the baked-in path, *not* in the symlink forest path. 

You can tell this is a problem, because if you build `cataclysmPackages.dark-days-ahead.withTiles.withMods(m: [ m.tileSets.undead-people ])`, you won't be able to actually pick UNDEAD_PEOPLE from the options screen. 

We could do something like this:

```suggestion
  paths = [ unwrapped ] ++ mods;
  
  nativeBuildInputs = [
    makeWrapper
  ];
  postBuild = ''
    wrapProgram $out/bin/${unwrapped.meta.mainProgram} \
      --add-flags "--basepath $out"
  '';
```

CDDA doesn't seem to take any environment variables that would let us do this, so adding flags seems the way to go. 

As an aside, upstream [dropped tilesets from the main repo in master](https://github.com/CleverRaven/Cataclysm-DDA/pull/81758), so at some point in the future we'll probably need to package https://github.com/I-am-Erk/CDDA-Tilesets, which is where they live now. Having a working wrapper will be more desirable then.
