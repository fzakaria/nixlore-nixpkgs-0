From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Thu, 22 Oct 2026 15:00:14 +0000
Message-ID: <576526.c6343918400@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#issuecomment-6343918400
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsi686Linux.minimal-bootstrap.stdenv` does not build for me against this PR:
```
error: builder for '/nix/store/bf6p714jkas0ld5lih2hnwcbzdqnv3bc-bootstrap-coreutils-musl-9.11.drv' failed with exit code 1;
       last 30 log lines:
       > make[2]: Leaving directory '/build/coreutils-9.11'
       > make[1]: Leaving directory '/build/coreutils-9.11'
       > + make -j 1 install MAKEINFO=true SUBDIRS=.
       > /nix/store/hn4qx50v8ijbg78cmbv3qa818w0a8nsf-bash-2.05b/bin/bash: line 1: env: command not found
       > make  install-recursive
       > make[1]: Entering directory '/build/coreutils-9.11'
       > /nix/store/hn4qx50v8ijbg78cmbv3qa818w0a8nsf-bash-2.05b/bin/bash: line 1: env: command not found
       > Making install in .
       > make[2]: Entering directory '/build/coreutils-9.11'
       > /nix/store/hn4qx50v8ijbg78cmbv3qa818w0a8nsf-bash-2.05b/bin/bash: line 1: env: command not found
       > make[3]: Entering directory '/build/coreutils-9.11'
       > /nix/store/hn4qx50v8ijbg78cmbv3qa818w0a8nsf-bash-2.05b/bin/bash: line 1: env: command not found
       >  /nix/store/3947b9vds6bf1gkqg5z8rfby9brkl6x2-bootstrap-coreutils-5.0/bin/mkdir -p '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/bin'
       >   src/ginstall -c src/ginstall '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/bin/./install'
       >   src/ginstall -c src/chroot src/hostid src/timeout src/nice src/who src/users src/pinky src/stty src/df src/[ src/b2sum src/base64 src/base32 src/basenc src/basename src/cat src/chgrp src/chmod src/chown src/cksum src/comm src/cp src/csplit src/cut src/date src/dd src/dir src/dircolors src/dirname src/du src/echo src/env src/expand src/expr src/factor src/false src/fmt src/fold src/groups src/head src/id src/join src/link src/ln src/logname src/ls src/md5sum src/mkdir src/mkfifo src/mknod src/mktemp src/mv src/nl src/nproc src/nohup src/numfmt src/od src/paste src/pathchk src/pr src/printenv src/printf src/ptx src/pwd src/readlink src/realpath src/rm src/rmdir src/seq src/sha1sum src/sha224sum src/sha256sum src/sha384sum src/sha512sum src/shred src/shuf src/sleep src/sort src/split src/stat src/sum src/sync src/tac src/tail src/tee src/test src/touch src/tr src/true src/truncate src/tsort src/tty src/uname src/unexpand src/uniq src/unlink src/vdir src/wc src/whoami src/yes '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/bin'
       > make  install-exec-hook
       > make[4]: Entering directory '/build/coreutils-9.11'
       > /nix/store/hn4qx50v8ijbg78cmbv3qa818w0a8nsf-bash-2.05b/bin/bash: line 1: env: command not found
       > make[4]: Leaving directory '/build/coreutils-9.11'
       >  /nix/store/3947b9vds6bf1gkqg5z8rfby9brkl6x2-bootstrap-coreutils-5.0/bin/mkdir -p '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/info'
       >  src/ginstall -c -m 644 ./doc/coreutils.info '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/info'
       >  /nix/store/3947b9vds6bf1gkqg5z8rfby9brkl6x2-bootstrap-coreutils-5.0/bin/mkdir -p '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man/man1'
       >  src/ginstall -c -m 644 man/chroot.1 man/hostid.1 man/timeout.1 man/nice.1 man/who.1 man/users.1 man/pinky.1 man/stty.1 man/df.1 man/b2sum.1 man/base64.1 man/base32.1 man/basenc.1 man/basename.1 man/cat.1 man/chgrp.1 man/chmod.1 man/chown.1 man/cksum.1 man/comm.1 man/cp.1 man/csplit.1 man/cut.1 man/date.1 man/dd.1 man/dir.1 man/dircolors.1 man/dirname.1 man/du.1 man/echo.1 man/env.1 man/expand.1 man/expr.1 man/factor.1 man/false.1 man/fmt.1 man/fold.1 man/install.1 man/groups.1 man/head.1 '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man/man1'
       >  src/ginstall -c -m 644 man/id.1 man/join.1 man/link.1 man/ln.1 man/logname.1 man/ls.1 man/md5sum.1 man/mkdir.1 man/mkfifo.1 man/mknod.1 man/mktemp.1 man/mv.1 man/nl.1 man/nproc.1 man/nohup.1 man/numfmt.1 man/od.1 man/paste.1 man/pathchk.1 man/pr.1 man/printenv.1 man/printf.1 man/ptx.1 man/pwd.1 man/readlink.1 man/realpath.1 man/rm.1 man/rmdir.1 man/seq.1 man/sha1sum.1 man/sha224sum.1 man/sha256sum.1 man/sha384sum.1 man/sha512sum.1 man/shred.1 man/shuf.1 man/sleep.1 man/sort.1 man/split.1 man/stat.1 '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man/man1'
       >  src/ginstall -c -m 644 man/sum.1 man/sync.1 man/tac.1 man/tail.1 man/tee.1 man/test.1 man/touch.1 man/tr.1 man/true.1 man/truncate.1 man/tsort.1 man/tty.1 man/uname.1 man/unexpand.1 man/uniq.1 man/unlink.1 man/vdir.1 man/wc.1 man/whoami.1 man/yes.1 '/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man/man1'
       > make[3]: Leaving directory '/build/coreutils-9.11'
       > make[2]: Leaving directory '/build/coreutils-9.11'
       > make[1]: Leaving directory '/build/coreutils-9.11'
       > + rm -rf /nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/info /nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man
       > rm: `/nix/store/mphk2pjsn78xz7y09rqh5djhdxi7qz5p-bootstrap-coreutils-musl-9.11/share/man' changed dev/ino
```
also tried `nix-build -A pkgsi686Linux.minimal-bootstrap.coreutils-musl --cores 1` and `nix-build -A pkgsi686Linux.minimal-bootstrap.coreutils-musl --build-dir /tmp`: same failure.
```
$ nix --version
nix (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3msbcyp8qn40najr0wh1fs7lc78f49y7-lix-2.95.4/share
$ git show
commit b8e79fcb57a9428e505a37369a8357b2d85c72ec (HEAD -> pr-576526)
Author: Aleksi Hannula <ahannula4+nixgit@gmail.com>
Date:   2026-10-20 22:50:35 +0300

    minimal-bootstrap.tinycc-{mes,musl*}: fetch from mirror

    The upstream repository has Anubis in front of tarball fetches.
```
this may well be an existing issue though and not a regression, as i've seen symptoms similar to this (inodes leaking through the build sandbox with values too large for 32-bit glibc to handle -- maybe that's what the "changed dev/ino" is signaling) in pkgsi686Linux packages downstream of the bootstrap before.
