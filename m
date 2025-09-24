From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Wed, 24 Sep 2025 14:03:45 +0000
Message-ID: <445078.rc2375920635@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.1376ce754f6f@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.1376ce754f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2375920635
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
> @@ -91,52 +86,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    '';
> +
> +  cmakeFlags = cmakeFlagsDisallowDownload;
>  
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir -p $out/{Applications,bin,lib}
>      mv $out/meshlab.app $out/Applications/
>      ln $out/Applications/meshlab.app/Contents/Frameworks/libmeshlab-common.dylib $out/lib/

```suggestion
    ln $out/Applications/meshlab.app/Contents/Frameworks/libmeshlab-common{,-gui}.dylib $out/lib/
```
```sh
dyld[35858]: Library not loaded: /nix/store/qwf40rx85ig2b1ynzpfn8npbqhzmslg0-meshlab-2025.07/lib/libmeshlab-common-gui.dylib
  Referenced from: <0995B26B-3F8F-37DC-98A1-BCD13B340300> /nix/store/qwf40rx85ig2b1ynzpfn8npbqhzmslg0-meshlab-2025.07/Applications/meshlab.app/Contents/MacOS/.meshlab-wrapped
  Reason: tried: '/nix/store/qwf40rx85ig2b1ynzpfn8npbqhzmslg0-meshlab-2025.07/lib/libmeshlab-common-gui.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/qwf40rx85ig2b1ynzpfn8npbqhzmslg0-meshlab-2025.07/lib/libmeshlab-common-gui.dylib' (no such file), '/nix/store/qwf40rx85ig2b1ynzpfn8npbqhzmslg0-meshlab-2025.07/lib/libmeshlab-common-gui.dylib' (no such file), '/usr/local/lib/libmeshlab-common-gui.dylib' (no such file), '/usr/lib/libmeshlab-common-gui.dylib' (no such file, not in dyld cache)
zsh: abort      ./result/bin/meshlab
```
