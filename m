From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Thu, 09 Oct 2025 07:15:50 +0000
Message-ID: <449689.rc2415791612@nixpkgs.nixlore.dev>
In-Reply-To: <449689.patch.4cd527d969ee@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev> <449689.patch.4cd527d969ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2415791612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./patches/3.0-immodules.cache.patch
>      ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
> +    ./patches/3.0-clang-tests-sincos.patch

Also please include the context in the commit message or ideally the patch comment to make it easier for the person upgrading to find out if the patch is still needed (see e.g. the Darwin patch below).
```suggestion
    # Backported from https://gitlab.gnome.org/GNOME/gtk/-/commit/6cb612ac15923844155885b7eaa02764de84936e
    # With changes xxx.
    # Not upstreamed yet.
    ./patches/3.0-clang-tests-sincos.patch
```
Also please include the error message in the commit, the hydra logs may disappear:
```
FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o 
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
      |     ^
../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
```
