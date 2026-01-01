From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 15:11:02 +0000
Message-ID: <475728.rc2656421130@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656009174@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656009174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656421130
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/pince
> +    cp -r * $out/share/pince/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/pince \

I tried with `buildPythonApplication` and idk if it can work. this is not a regular python project and the dir structure confuses it. Am I doing something wrong?

```
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
error: Cannot build '/nix/store/kj5w4rh8sx1v696jmq465jn47jhpjd72-pince-0.4.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m407b9mwbqpp0wfyvd5xa6v0sm5awl1i-pince-0.4.5
         /nix/store/sarck7cg7fs8ixnyilmb5gg2bqixvcbf-pince-0.4.5-dist
       Last 25 log lines:
       > Updating 'i18n/ts/it_IT.qm'...
       >     Generated 28 translation(s) (13 finished and 15 unfinished)
       >     Ignored 527 untranslated source text(s)
       > Updating 'i18n/ts/zh_CN.qm'...
       >     Generated 473 translation(s) (464 finished and 9 unfinished)
       >     Ignored 82 untranslated source text(s)
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > error: Multiple top-level packages discovered in a flat-layout: ['tr', 'GUI', 'i18n', 'media', 'libpince'].
       >
       > To avoid accidental inclusion of unwanted files or directories,
       > setuptools will not proceed with this build.
       >
       > If you are trying to create a single distribution with multiple packages
       > on purpose, you should not rely on automatic discovery.
       > Instead, consider the following options:
       >
       > 1. set up custom discovery (`find` directive with `include` or `exclude`)
       > 2. use a `src-layout`
       > 3. explicitly set `py_modules` or `packages` with a list of names
       >
       > To find more information, look for "package discovery" on setuptools docs.
       >
       > ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
       For full logs, run:
         nix log /nix/store/kj5w4rh8sx1v696jmq465jn47jhpjd72-pince-0.4.5.drv
```
