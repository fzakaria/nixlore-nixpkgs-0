From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: avoid bwrap
Date: Mon, 08 Sep 2025 02:03:42 +0000
Message-ID: <441078.rc2328980116@nixpkgs.nixlore.dev>
In-Reply-To: <441078.rc2328931099@nixpkgs.nixlore.dev>
References: <441078@nixpkgs.nixlore.dev> <441078.rc2328931099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441078#discussion_r2328980116
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -1,43 +1,62 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${finalAttrs.appimageContents}/AppRun $out/bin/archipelago \
> +      --set APPDIR '${finalAttrs.appimageContents}' \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.runtimeDependencies} \

Thanks for the suggestion, uncovered some extra dependencies and now it runs without `nix-ld`! It seems `mtdev` still needs to be in `LD_LIBRARY_PATH` though, just being in `runtimeDependencies` doesn't seem to be enough.
```
OSError: libmtdev.so.1: cannot open shared object file: No such file or directory
```

Due to that I went ahead and left the derivation's original dependencies in `LD_LIBRARY_PATH`.
