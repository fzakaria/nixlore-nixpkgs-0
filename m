From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: avoid bwrap
Date: Wed, 10 Sep 2025 21:33:04 +0000
Message-ID: <441078.rc2337969230@nixpkgs.nixlore.dev>
In-Reply-To: <441078.rc2328931099@nixpkgs.nixlore.dev>
References: <441078@nixpkgs.nixlore.dev> <441078.rc2328931099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441078#discussion_r2337969230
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

> You might be able to avoid the LD_LIBRARY_PATH by manually adding an rpath for the package libmtdev.so.1's from, I've seen this used a few times.
> 
> ```
> postFixup = ''
>     patchelf --add-rpath ${lib.makeLibraryPath [ mtdev ]} $out/bin/mybin
> '';
> ```

Unfortunately it doesn't seem we can do that in this case since it's loaded from a compiled `.pyc` file instead of a regular ELF or shared library. However I did realize that `xsel` and `xclip` should probably be in `binPath` since kivy uses `subprocess.Popen` to run them so I've moved them there. I think `mtdev` is the only thing that needs to be on `LD_LIBRARY_PATH`.

Let me know if you have any other ideas.
