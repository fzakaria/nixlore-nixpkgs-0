From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: 1.1.8 -> 1.1.12
Date: Mon, 25 Aug 2025 23:13:15 +0000
Message-ID: <436882.rc2299334149@nixpkgs.nixlore.dev>
In-Reply-To: <436882.rc2299266234@nixpkgs.nixlore.dev>
References: <436882@nixpkgs.nixlore.dev> <436882.rc2299266234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436882#discussion_r2299334149
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
> @@ -14,20 +15,19 @@
> [...]
> -    owner = "acshk";
> -    repo = "acsccid";
> -    tag = "v${version}";
> -    sha256 = "12aahrvsk21qgpjwcrr01s742ixs44nmjkvcvqyzhqb307x1rrn3";
> +  src = fetchurl {
> +    url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
> +    sha256 = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
>    };

The GitHub and sourceforge source are different, for some reason.
The GitHub source has no `Makefile.in`, so requires running all those configuration commands - 
```
    libtoolize --force
    aclocal
    autoheader
    automake --force-missing --add-missing
    autoconf
```

However, this doesn't work with gettext 0.24 and later (which is what nixpkgs now uses), where you have to pass the gettext path into `autoreconf`.... something like `autoreconf -fvi -I /usr/share/gettext/m4` on a different distro like arch - 
*or*, could do what the prev user's PR did (they have deleted account) and what i copied in this one, switch the source to sourceforge, and get rid of all the extra workarounds because there's a `Makefile.im` in the sourceforge release.


Here's the sourceforge release:
```
 ls -R
aclocal.m4  ChangeLog    configure     INSTALL  Makefile.am  README
AUTHORS     config       configure.ac  m4       Makefile.in  src
bootstrap   config.h.in  COPYING       MacOSX   NEWS

./config:
ar-lib   config.guess  config.sub  install-sh  missing
compile  config.rpath  depcomp     ltmain.sh   ylwrap

./m4:
libtool.m4  ltoptions.m4  ltsugar.m4  ltversion.m4  lt~obsolete.m4

./MacOSX:
configure            debuglog.h    pcsclite.h  winscard.h
convert_reader_h.pl  ifdhandler.h  reader.h    wintypes.h

./src:
92_pcscd_acsccid.rules  create_Info_plist.pl  simclist.c
acr38cmd.c              debug.c               simclist.h
acr38cmd.h              debug.h               strlcpy.c
ccid.c                  defs.h                strlcpycat.h
ccid.h                  ifdhandler.c          supported_readers.txt
ccid_ifdhandler.h       Info.plist.src        tokenparser.c
ccid_usb.c              Makefile.am           tokenparser.l
ccid_usb.h              Makefile.in           towitoko
commands.c              misc.h                utils.c
commands.h              openct                utils.h
convert_version.pl      parser.h

./src/openct:
buffer.c  checksum.c  LICENSE     proto-t1.h
buffer.h  checksum.h  proto-t1.c  README

./src/towitoko:
atr.c  atr.h  COPYING  defines.h  pps.c  pps.h  README
```

and here's the GitHub:
```
❯ ls -R
AUTHORS    configure.ac  INSTALL  Makefile.am  README
bootstrap  COPYING       MacOSX   NEWS         src

./MacOSX:
configure            debuglog.h    pcsclite.h  winscard.h
convert_reader_h.pl  ifdhandler.h  reader.h    wintypes.h

./src:
92_pcscd_acsccid.rules  debug.c         strlcpycat.h
acr38cmd.c              debug.h         supported_readers.txt
acr38cmd.h              defs.h          tokenparser.l
ccid.c                  ifdhandler.c    towitoko
ccid.h                  Info.plist.src  utils.c
ccid_ifdhandler.h       Makefile.am     utils.h
ccid_usb.c              misc.h          
ccid_usb.h              openct          
commands.c              parser.h        
commands.h              simclist.c      
convert_version.pl      simclist.h      
create_Info_plist.pl    strlcpy.c       

./src/openct:
buffer.c  checksum.c  LICENSE     proto-t1.h
buffer.h  checksum.h  proto-t1.c  README

./src/towitoko:
atr.c  atr.h  COPYING  defines.h  pps.c  pps.h  README
```

You'll see that the sourceforge release has a config folder, an m4 folder, a bunch of m4 files, etc, as if someone has already run all the `configure` pipeline (and it builds correctly!)
