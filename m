From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Wed, 01 Apr 2026 14:44:57 +0000
Message-ID: <500040.rc3022588477@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3009233881@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3009233881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3022588477
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix

We still have errors:
```
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -A pkgs.dejavu_fonts.full-ttf
...
Running phase: installPhase
install flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash install
make: *** No rule to make target 'install'.  Stop.
note: keeping build directory '/nix/var/nix/builds/nix-4032618-2159209775/build'
error: Cannot build '/nix/store/jxdyav24b3dc0clz3l44mlky29ihv6zn-dejavu-fonts-full-2.37.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/qbs4sjvza6jbhl5yqmsg42fs8vjvcvry-dejavu-fonts-full-2.37
       Last 25 log lines:
       >  Version: 20251009
       >  Based on sources from 2025-10-09 00:00 UTC-D.
       > mv tmp/DejaVuSerifCondensed-Italic.sfd.ttf build/DejaVuSerifCondensed-Italic.ttf
       > scripts/ttpostproc.pl build/DejaVuSerifCondensed-Italic.ttf
       > rm -f build/DejaVuSerifCondensed-Italic.ttf~
       > touch -r tmp/DejaVuSerifCondensed-Italic.sfd build/DejaVuSerifCondensed-Italic.ttf
       > [1] src/DejaVuSerifCondensed.sfd => tmp/DejaVuSerifCondensed.sfd
       > install -d tmp/
       > sed "s@\(Version:\? \)\(0\.[0-9]\+\.[0-9]\+\|[1-9][0-9]*\.[0-9]\+\)@\12.37@" src/DejaVuSerifCondensed.sfd > tmp/DejaVuSerifCondensed.sfd
       > touch -r src/DejaVuSerifCondensed.sfd tmp/DejaVuSerifCondensed.sfd
       > [3] tmp/DejaVuSerifCondensed.sfd => build/DejaVuSerifCondensed.ttf
       > install -d build/
       > scripts/generate.pe tmp/DejaVuSerifCondensed.sfd
       > Copyright (c) 2000-2025. See AUTHORS for Contributors.
       >  License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
       >  with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
       >  Version: 20251009
       >  Based on sources from 2025-10-09 00:00 UTC-D.
       > mv tmp/DejaVuSerifCondensed.sfd.ttf build/DejaVuSerifCondensed.ttf
       > scripts/ttpostproc.pl build/DejaVuSerifCondensed.ttf
       > rm -f build/DejaVuSerifCondensed.ttf~
       > touch -r tmp/DejaVuSerifCondensed.sfd build/DejaVuSerifCondensed.ttf
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run:
         nix-store -l /nix/store/jxdyav24b3dc0clz3l44mlky29ihv6zn-dejavu-fonts-full-2.37.drv
```
