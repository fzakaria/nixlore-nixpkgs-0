From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Wed, 16 Sep 2026 19:13:13 +0000
Message-ID: <562239.c5703121493@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239#issuecomment-5703121493
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libreoffice-unwrapped` fails to build on master?

```
libreoffice> Running phase: buildPhase
libreoffice> build flags: -j10 SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash SHELL=/nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin/bash
libreoffice> mkdir -p /build/libreoffice-26.8.0.3/instdir
libreoffice> Automatic fetching of external tarballs is disabled.
libreoffice> /build/libreoffice-26.8.0.3/solenv/bin/install-gdb-printers -a /build/libreoffice-26.8.0.3/instdir -c
libreoffice> make -j 10  -rs -f /build/libreoffice-26.8.0.3/Makefile.gbuild build  
libreoffice> make[1]: warning: -j10 forced in submake: resetting jobserver mode.
libreoffice> /nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin/bash: line 1: git: command not found
libreoffice> /nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin/bash: line 1: /build/libreoffice-26.8.0.3/workdir/UnpackedTarball/dragonbox.version: No such file or directory
libreoffice> make[1]: *** [/build/libreoffice-26.8.0.3/solenv/gbuild/UnpackedTarball.mk:170: /build/libreoffice-26.8.0.3/workdir/UnpackedTarball/dragonbox.version] Error 1
libreoffice> make[1]: *** Waiting for unfinished jobs....
libreoffice> make: *** [Makefile:312: build] Error 2
```

Reverting this bump makes the build succeed again.
