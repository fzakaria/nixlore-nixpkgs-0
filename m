From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build with modern compilers
Date: Sat, 10 Jan 2026 11:58:30 +0000
Message-ID: <478703.rc2678596546@nixpkgs.nixlore.dev>
In-Reply-To: <478703.rc2678587633@nixpkgs.nixlore.dev>
References: <478703@nixpkgs.nixlore.dev> <478703.rc2678587633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478703#discussion_r2678596546
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
>      install_name_tool -add_rpath ${mesa_glu.out}/lib $out/lib/magic/tcl/magicexec
>    '';
>  
> -  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-implicit-function-declaration";

It seems GCC 15 is stricter with K&R style prototypes:

gonsolo nixpkgs:nix build .#magic-vlsi
error: Cannot build '/nix/store/z7krjgda5s0vhkfnnff9k2m4gwx0hgpa-magic-vlsi-8.3.573.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/lj5pbdcaa7zlav3bwrs1hpcw0al3v4qs-magic-vlsi-8.3.573
       Last 25 log lines:
       > CMWcmmnds.c:616:13: error: too many arguments to function 'WindAreaChanged'; expected 0, have 2
       >   616 |             WindAreaChanged(w, &screenR);
       >       |             ^~~~~~~~~~~~~~~ ~
       > ../windows/windows.h:288:13: note: declared here
       >   288 | extern void WindAreaChanged();
       >       |             ^~~~~~~~~~~~~~~
       > CMWcmmnds.c:621:5: error: too many arguments to function 'WindSurfaceToScreen'; expected 0, have 3
       >   621 |     WindSurfaceToScreen(w, &cmwCurrentColorArea, &screenR);
       >       |     ^~~~~~~~~~~~~~~~~~~ ~
       > ../windows/windows.h:281:13: note: declared here
       >   281 | extern void WindSurfaceToScreen();
       >       |             ^~~~~~~~~~~~~~~~~~~
       > CMWcmmnds.c:622:5: error: too many arguments to function 'WindAreaChanged'; expected 0, have 2
       >   622 |     WindAreaChanged(w, &screenR);
       >       |     ^~~~~~~~~~~~~~~ ~
       > ../windows/windows.h:288:13: note: declared here
       >   288 | extern void WindAreaChanged();
       >       |             ^~~~~~~~~~~~~~~
       > make[1]: *** [../rules.mak:29: CMWcmmnds.o] Error 1
       > --- linking libbplane.o
       > rm -f libbplane.o
       > ld -r  bpDump.o bpUtils.o bpBins.o bpEnum.o bpMain.o bpStat.o -o libbplane.o
       > make[1]: Leaving directory '/build/source/bplane'
       > make[1]: Leaving directory '/build/source/cmwind'
       > make: *** [Makefile:59: cmwind/libcmwind.o] Error 2
