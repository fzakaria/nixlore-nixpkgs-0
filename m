From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-utils
Date: Tue, 05 May 2026 07:27:18 +0000
Message-ID: <516765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516765
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build from staging / db5b5711a81be208de19c216e39b969290d5ea7c

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/wkl3p8lhrshx6633bk96lkajqfpsyx85-xdg-utils-1.2.1.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1
       Last 178 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/amw3ilbn3wl2x4dy1ypsvzd6rf2nwaqw-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/bs2ggcj0dlhyb7xwlc73r4rcmfkh1ycc-allow-forcing-portal-use.patch
       > patching file scripts/xdg-open.in
       > Hunk #1 succeeded at 596 (offset 88 lines).
       > applying patch /nix/store/lc5mrc1mxv0yszm6iwj1d510y4bl0ag4-enable-xdg-terminal.patch
       > patching file scripts/Makefile.in
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/p2pw8zg2jk47i4mflmzsjfd6pgidgr06-bash-interactive-5.3p9/bin/sh"
       > configure flags: --prefix=/nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1
       > checking whether make sets $(MAKE)... yes
       > checking for a BSD-compatible install... /nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/install -c
       > checking for xmlto... /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating scripts/Makefile
       > config.status: creating tests/Makefile
       > config.status: creating autotests/Makefile
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
       > make[1]: Entering directory '/build/source/scripts'
       > (cat html/index.html.pre; \
       >          xsltproc xsl/refentry2htmlindex.xsl desc/xdg-desktop-menu.xml desc/xdg-desktop-icon.xml desc/xdg-mime.xml desc/xdg-icon-resource.xml desc/xdg-open.xml desc/xdg-email.xml desc/xdg-screensaver.xml desc/xdg-settings.xml desc/xdg-terminal.xml; \
       >          cat html/index.html.post ) > html/index.html
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-desktop-menu.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-desktop-icon.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-mime.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-icon-resource.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-open.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-email.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-screensaver.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-settings.xml)
       > (cd html;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto html-nochunks ../desc/xdg-terminal.xml)
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-desktop-menu.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-desktop-menu
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-desktop-menu
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-desktop-menu
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-desktop-menu
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-desktop-menu
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-desktop-menu
       > Note: Writing xdg-desktop-menu.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-desktop-icon.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-desktop-icon
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-desktop-icon
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-desktop-icon
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-desktop-icon
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-desktop-icon
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-desktop-icon
       > Note: Writing xdg-desktop-icon.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-mime.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-mime
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-mime
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-mime
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-mime
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-mime
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-mime
       > Note: Writing xdg-mime.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-icon-resource.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-icon-resource
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-icon-resource
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-icon-resource
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-icon-resource
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-icon-resource
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-icon-resource
       > Note: Writing xdg-icon-resource.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-open.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-open
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-open
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-open
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-open
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-open
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-open
       > Note: Writing xdg-open.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-email.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-email
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-email
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-email
       > Warn: AUTHOR sect.: no personblurb|contrib for Jeremy White        xdg-email
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-email
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-email
       > Note: Writing xdg-email.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-screensaver.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Bryce Harrington    xdg-screensaver
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-screensaver
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-screensaver
       > Note: Writing xdg-screensaver.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-settings.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Mike Mammarella     xdg-settings
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-settings
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-settings
       > Note: Writing xdg-settings.1
       > (cd man;/nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto man ../desc/xdg-terminal.xml)
       > Warn: AUTHOR sect.: no personblurb|contrib for Kevin Krammer       xdg-terminal
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr  xdg-terminal
       > Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso  xdg-terminal
       > Note: Writing xdg-terminal.1
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-desktop-menu.xml
       > awk -f generate-help-script.awk xdg-desktop-menu.in | sed -e 's/@NAME@/'xdg-desktop-menu'/g' > xdg-desktop-menu
       > chmod a+x xdg-desktop-menu
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-desktop-icon.xml
       > awk -f generate-help-script.awk xdg-desktop-icon.in | sed -e 's/@NAME@/'xdg-desktop-icon'/g' > xdg-desktop-icon
       > chmod a+x xdg-desktop-icon
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-mime.xml
       > awk -f generate-help-script.awk xdg-mime.in | sed -e 's/@NAME@/'xdg-mime'/g' > xdg-mime
       > chmod a+x xdg-mime
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-icon-resource.xml
       > awk -f generate-help-script.awk xdg-icon-resource.in | sed -e 's/@NAME@/'xdg-icon-resource'/g' > xdg-icon-resource
       > chmod a+x xdg-icon-resource
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-open.xml
       > awk -f generate-help-script.awk xdg-open.in | sed -e 's/@NAME@/'xdg-open'/g' > xdg-open
       > chmod a+x xdg-open
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-email.xml
       > awk -f generate-help-script.awk xdg-email.in | sed -e 's/@NAME@/'xdg-email'/g' > xdg-email
       > chmod a+x xdg-email
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-screensaver.xml
       > awk -f generate-help-script.awk xdg-screensaver.in | sed -e 's/@NAME@/'xdg-screensaver'/g' > xdg-screensaver
       > chmod a+x xdg-screensaver
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-settings.xml
       > awk -f generate-help-script.awk xdg-settings.in | sed -e 's/@NAME@/'xdg-settings'/g' > xdg-settings
       > chmod a+x xdg-settings
       > /nix/store/damrdqszp444md1vijbvjsqh0x9mvla6-xmlto-0.0.29/bin/xmlto txt desc/xdg-terminal.xml
       > awk -f generate-help-script.awk xdg-terminal.in | sed -e 's/@NAME@/'xdg-terminal'/g' > xdg-terminal
       > chmod a+x xdg-terminal
       > echo > README
       > rm xdg-terminal.txt xdg-open.txt xdg-screensaver.txt xdg-settings.txt xdg-desktop-icon.txt xdg-icon-resource.txt xdg-desktop-menu.txt xdg-email.txt xdg-mime.txt
       > make[1]: Leaving directory '/build/source/scripts'
       > make[1]: Entering directory '/build/source/tests'
       > make[1]: Nothing to be done for 'all'.
       > make[1]: Leaving directory '/build/source/tests'
       > make[1]: Entering directory '/build/source/autotests'
       > make[1]: Nothing to be done for 'all'.
       > make[1]: Leaving directory '/build/source/autotests'
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash install
       > cd `dirname scripts/__install__` && make install
       > make[1]: Entering directory '/build/source/scripts'
       > mkdir -p /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin
       > for x in xdg-desktop-menu xdg-desktop-icon xdg-mime xdg-icon-resource xdg-open xdg-email xdg-screensaver xdg-settings xdg-terminal ; do \
       >     /nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/install -c   $x /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin ; \
       > done
       > mkdir -p /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/share/man
       > mkdir -p /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/share/man/man1
       > for x in man/xdg-desktop-menu.1 man/xdg-desktop-icon.1 man/xdg-mime.1 man/xdg-icon-resource.1 man/xdg-open.1 man/xdg-email.1 man/xdg-screensaver.1 man/xdg-settings.1 man/xdg-terminal.1 ; do \
       >     if [ -f $x ]; then \
       >         /nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/install -c  -m 644  $x /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/share/man/man1 ; \
       >     fi ; \
       > done
       > make[1]: Leaving directory '/build/source/scripts'
       > cd `dirname tests/__install__` && make install
       > make[1]: Entering directory '/build/source/tests'
       > make[1]: Nothing to be done for 'install'.
       > make[1]: Leaving directory '/build/source/tests'
       > cd `dirname autotests/__install__` && make install
       > make[1]: Entering directory '/build/source/autotests'
       > make[1]: Nothing to be done for 'install'.
       > make[1]: Leaving directory '/build/source/autotests'
       > Running phase: fixupPhase
       > [resholve context] : invoking resholve with ***
       > [resholve context] RESHOLVE_LORE=/nix/store/i0aj4xvwsfx7lgdzmzqb3viibpnz5p8n-more-binlore
       > [resholve context] RESHOLVE_EXECER=cannot:/nix/store/lsn5j2krmifma5aka3k2q7vvkv2vcqgd-xdg-user-dirs-0.20/bin/xdg-user-dir
       > [resholve context] RESHOLVE_FAKE='external:explorer.exe;gnome-default-applications-properties;kde-config;xprop;gconftool-2'
       > [resholve context] RESHOLVE_INPUTS=/nix/store/y4vsfzk0af3h0nvsc07gn5p7xz933rrf-dbus-1.16.2/bin:/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin:/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/bin:/nix/store/kgxafhycw2kybbqih759ykc2043qyi5j-gnused-4.9/bin:/nix/store/lsn5j2krmifma5aka3k2q7vvkv2vcqgd-xdg-user-dirs-0.20/bin
       > [resholve context] RESHOLVE_INTERPRETER=/nix/store/p2pw8zg2jk47i4mflmzsjfd6pgidgr06-bash-interactive-5.3p9/bin/bash
       > [resholve context] RESHOLVE_KEEP='$KDE_SESSION_VERSION'
       > [resholve context] RESHOLVE_PROLOGUE=/nix/store/g5fv531lzlaf7hcbdrm9kcdwfsxvj7lw-xdg-utils-prologue
       > [resholve context] /nix/store/rd754glbvbcn0pykhq6j3b9ymwh0w6m5-resholve-0.10.7/bin/resholve --overwrite bin/xdg-desktop-icon
       >                   eval 'cp "$desktop_file" "$x/$basefile"'$xdg_redirect_output
       >                        ^
       > /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin/xdg-desktop-icon:781: FEEDBACK WANTED: Letting quoted 'eval' through for now.
       >
       > https://github.com/abathur/resholve/issues/2
       >               grep -q "^Exec.*$base" "$file" || continue
       >               ^~~~
       > /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin/xdg-desktop-icon:247: I don't have any lore for '/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/bin/grep'
       For full logs, run:
         nix log /nix/store/wkl3p8lhrshx6633bk96lkajqfpsyx85-xdg-utils-1.2.1.drv
```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.6`
 - nixpkgs: `not found`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516765
