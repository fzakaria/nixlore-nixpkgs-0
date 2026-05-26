From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.29 -> 0.0.31
Date: Tue, 26 May 2026 05:28:39 +0000
Message-ID: <524309.rc3301418472@nixpkgs.nixlore.dev>
In-Reply-To: <524309.rc3301351098@nixpkgs.nixlore.dev>
References: <524309@nixpkgs.nixlore.dev> <524309.rc3301351098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524309#discussion_r3301418472
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
> @@ -11,21 +11,21 @@
> [...]
> +    hash = "sha256-0eESaBe9FGqDrAumS8ANEEaB4FgbZsgWX1487J3Li4I=";
>    };
>  
> -  vendorHash = "sha256-XksCJ9b5NDIutwqnWP63R2udp/Y5qkkgo2a4TPUi0Z4=";
> +  vendorHash = "sha256-A+y63w+sEleXFh4ZHgFo1IhsQ2KhqqKW4vRPi393atI=";
>  
>    # if using webUI build it
>    # use env because of https://github.com/NixOS/nixpkgs/issues/358844

hm actually wanted to take a spin locally and didn't work for me, it might have worked for you if you built once with env... and the cached artifact was in your nix store for second build?

(that's with your commit cherry-picked on top of nixos-unstable)
```
$ nix -L build -f . rmfakecloud
source> structuredAttrs is enabled
source> 
source> trying https://github.com/ddvk/rmfakecloud/archive/v0.0.31.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0           00:01              0
source> 100 571.2k   0 571.2k   0      0 215.5k      0           00:02              0
source> unpacking source archive /build/download.tar.gz
rmfakecloud-pnpm-deps> Running phase: unpackPhase
rmfakecloud-pnpm-deps> unpacking source archive /nix/store/4skmvbkpw297m5ydzn1jd6j1jgx260vj-source
rmfakecloud-pnpm-deps> source root is source/ui
[...]]
rmfakecloud-pnpm-deps> Downloading @swc/core-win32-ia32-msvc@1.9.2: 2.18 MB/9.14 MB
rmfakecloud> source root is source
rmfakecloud> Running phase: patchPhase
rmfakecloud> Running phase: updateAutotoolsGnuConfigScriptsPhase
rmfakecloud-pnpm-deps> Progress: resolved 389, reused 0, downloaded 174, added 174
rmfakecloud> Running phase: configurePhase
rmfakecloud-pnpm-deps> Downloading pdfjs-dist@4.4.168: 9.57 MB/10.12 MB
rmfakecloud> Executing pnpmConfigHook
rmfakecloud> Error: 'pnpmDeps' must be set when using pnpmConfigHook.
error: builder for '/nix/store/7m77vd07b6vh9h23m5zyp36wi4lgnsl4-rmfakecloud-0.0.31-go-modules.drv' failed with exit code 1
error (ignored): error: cannot unlink "/tmp/nix-shell.hirUFv/nix-build-rmfakecloud-pnpm-deps.drv-0/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/s8937l0yp7zj2hipdmlh2vc980b9ylan-rmfakecloud-0.0.31.drv' failed to build
```
