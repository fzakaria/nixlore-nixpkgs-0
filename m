From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Sat, 28 Nov 2026 14:17:00 +0000
Message-ID: <571896.c7240553773@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-7240553773
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this on top of current master (x86_64-linux).
> 
> The bump breaks readest. Since 2026-11-09, readest builds with CEF. Its `preBuild` checks that cef-binary has the same major version as `cef-dll-sys` in upstream's `Cargo.cef.lock`. In the packaged version (0.12.20) that is 151, so the build fails with the following error.
> 
> ```
> readest: Cargo.lock wants CEF major '151', but cef-binary is 156.0.7
> ```
> 
> readest's latest release (0.12.26) also pins 151, so updating readest would not help.
> 
> I think moving the bump to a separate PR would be better. That PR could pin readest to 151.3.24, the CEF version its `cef-dll-sys` was built for, with `cef-binary.override`, as jcef and bolt-launcher do.
> 
> The `withAngleLibs` default is computed from the `version` argument, which `overrideAttrs` does not change. A package that switches to another CEF version through `overrideAttrs` therefore gets a default based on cef-binary's own version.
> 
> For example, karere (#592630) switches to CEF 156.0.26 this way, and without `withAngleLibs = false` its build fails whenever cef-binary's own version is below 152.
> 
> obs-studio still needs its explicit `true`, because `lib.versionOlder` treats its version, the CEF branch number 7871, as newer than 151.
> 
> The cutoff could also be 151. Chromium links ANGLE statically on Linux since M151 (https://crrev.com/2a1c33410f). From then on, `libEGL.so` and `libGLESv2.so` are stubs. In 151.3.16, they export only C++ runtime symbols and no EGL or GL function. In 150.0.14, `libEGL.so` exports 115 `egl*` functions. Leaving the 151.x stubs unpatched does no harm, because according to CEF Chromium never loads them ([chromiumembedded/cef@07f67cd](https://github.com/chromiumembedded/cef/commit/07f67cd)).
> 
> The following diff on top of this PR computes the default from `finalAttrs.version` and lowers the cutoff to 151.
> 
> ```diff
> --- a/pkgs/by-name/ce/cef-binary/package.nix
> +++ b/pkgs/by-name/ce/cef-binary/package.nix
> @@ -37,7 +37,7 @@
>      aarch64-linux = "sha256-z5gomsnBU79gkceYpsGjpWOWbMh+o6zzG1rBhJm+EUg=";
>      x86_64-linux = "sha256-RsVf/5XajVy+LbD7oWQT4+JovyQKXeGluDIuPKzca/0=";
>    },
> -  withAngleLibs ? lib.versionOlder version "152",
> +  withAngleLibs ? null,
>  }:
>  
>  let
> @@ -77,7 +77,7 @@
>      attrs:
>      attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
>  in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cef-binary";
>    inherit version;
>  
> @@ -101,10 +101,20 @@
>      sed 's/-O0/-O2/' -i cmake/cef_variables.cmake
>      patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ${buildType}/chrome-sandbox
>      patchelf --add-needed libudev.so --set-rpath "${rpath}" ${buildType}/libcef.so
> -    ${lib.optionalString withAngleLibs ''
> -      patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> -      patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> -    ''}
> +    ${lib.optionalString
> +      (
> +        if withAngleLibs != null then
> +          withAngleLibs
> +        else
> +          # Since M151, ANGLE is linked into libcef.so (https://crrev.com/2a1c33410f)
> +          # and libEGL.so and libGLESv2.so are stubs, later dropped from the archive.
> +          lib.versionOlder finalAttrs.version "151"
> +      )
> +      ''
> +        patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> +        patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> +      ''
> +    }
>      patchelf --set-rpath "${gl_rpath}" ${buildType}/libvk_swiftshader.so
>      patchelf --set-rpath "${gl_rpath}" ${buildType}/libvulkan.so.1
>      cp --recursive . $out
> @@ -128,4 +138,4 @@
>      license = lib.licenses.bsd3;
>      platforms = builtins.attrNames srcHashes;
>    };
> -}
> +})
> ```
> 
> With this diff, I built the following:
> 
> * cef-binary at its default version, 156.0.7. Its archive no longer contains `libEGL.so` and `libGLESv2.so`.
> * cef-binary overridden to 151.3.16. `libEGL.so` and `libGLESv2.so` are left unpatched.
> * cef-binary overridden to 150.0.14, the version jcef pins. `libEGL.so` and `libGLESv2.so` are patched.
> * obs-studio, which sets `withAngleLibs = true` for its CEF 7871. `libEGL.so` and `libGLESv2.so` are patched.
> * karere from [karere: 3.1.1 -> 4.6.3 #592630](https://github.com/NixOS/nixpkgs/pull/592630), which does not set `withAngleLibs`. Its CEF also builds when cef-binary's own version is 151.3.16.
> 
> Nit: the obs-studio commit message says that OBS's CEF 6533 still ships `libEGL.so` and `libGLESv2.so`. On current master, obs-studio uses OBS's CEF 7871, which also ships them, so only the message is outdated.

Thanks for testing this on current master and for the suggestions.

**readest.** Agreed. The nixpkgs-review run with 156 here was on October 22 before readest switched to CEF on November 9. readest's `preBuild` rejects any cef-binary whose major version isn't 151; the bump can't land without pinning readest to 151.3.24 the way jcef and bolt-launcher are pinned.

**`overrideAttrs`.** Agreed, it's the same problem I raised for obs-studio [before](https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4418500516). Computing the default from `finalAttrs.version` fixes this for every package that changes the version through `overrideAttrs` and a missing file still fails the build. I can take the `finalAttrs` part of your diff with you as co-author.

I'll also rebase onto current master and update the obs-studio commit message since OBS is on CEF 7871 now.

Two questions for @SuperSandro2000 and @puffnfresh before I push:

1. **Where the bump goes.** @nyabinary asked for it [in this PR](https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6296337162). Should I keep it here and add a commit pinning readest to 151.3.24? Or move it and the `update.sh` change to a follow-up PR with the readest pin and keep this one to `withAngleLibs`? Karere builds either way once the default uses `finalAttrs.version`.
2. **The cutoff.** Keep 152 which leaves the 151.x outputs as they are on master, or lower it to 151 as @ilkecan suggests above?
