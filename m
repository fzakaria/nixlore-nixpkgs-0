From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 24 Apr 2026 14:50:05 +0000
Message-ID: <506150.rc3138478169@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3114471096@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3114471096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3138478169
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      inherit (source) hash;
> +    };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D "$src" "$out"/bin/mpm

The package seems to have troubles building this way:

```log
nixos@nixos ~/s/nixpkgs (master)> nix-build -A mpm-unwrapped
this derivation will be built:
  /nix/store/xsg4krmy4qav8j837vrps4fscvzga5zz-mpm-unwrapped-2026.3.drv
building '/nix/store/xsg4krmy4qav8j837vrps4fscvzga5zz-mpm-unwrapped-2026.3.drv
structuredAttrs is enabled
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
install: omitting directory '.'
error: Cannot build '/nix/store/xsg4krmy4qav8j837vrps4fscvzga5zz-mpm-unwrapped-2026.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/467glzq17ddz864kss2ddzrmqyhsa6xv-mpm-unwrapped-2026.3
       Last 9 log lines:
       > structuredAttrs is enabled
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > install: omitting directory '.'
       For full logs, run:
         nix log /nix/store/xsg4krmy4qav8j837vrps4fscvzga5zz-mpm-unwrapped-2026.3.drv
```
