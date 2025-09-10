From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: avoid bwrap
Date: Wed, 10 Sep 2025 14:30:24 +0000
Message-ID: <441078.rc2336971345@nixpkgs.nixlore.dev>
In-Reply-To: <441078.rc2328931099@nixpkgs.nixlore.dev>
References: <441078@nixpkgs.nixlore.dev> <441078.rc2328931099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441078#discussion_r2336971345
X-GitHub-Login: LunNova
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

You might be able to avoid the LD_LIBRARY_PATH by manually adding an rpath for the package libmtdev.so.1's from, I've seen this used a few times.

```
postFixup = ''
    patchelf --add-rpath ${lib.makeLibraryPath [ mtdev ]} $out/bin/mybin
'';
```
