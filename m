From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sun, 26 Apr 2026 09:45:20 +0000
Message-ID: <513348.c4321750933@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4321750933
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for raising this, [@thiagokokada](https://github.com/thiagokokada), what's the performance like when you process the manpage directly with groff 1.24.0, e.g.:
> 
> time groff -Tascii -man $PATH_TO/configuration.nix.5 > /dev/null

```
$ groff --version
GNU groff version 1.24.1
Copyright 1989-2026 Free Software Foundation, Inc. and others

This is free software, distributed under the terms of the GNU General Public
License, version 3, or any later version, at your option.  There is NO warranty;
not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

See the "COPYING", "FDL", and "LICENSES" files in the groff distribution or
package for additional notices and permissions.

programs in constructed pipeline:

GNU troff (groff) version 1.24.1
GNU grops (groff) version 1.24.1

$ time zcat /run/current-system/sw/share/man/man5/configuration.nix.5.gz | groff -Tascii -man >/dev/null
groff -Tascii -man > /dev/null  15.82s user 34.43s system 104% cpu 48.090 total
```

`zcat` time itself is very fast, so the issue here is `groff`:

```
$ time zcat /run/current-system/sw/share/man/man5/configuration.nix.5.gz >/dev/null
zcat /run/current-system/sw/share/man/man5/configuration.nix.5.gz > /dev/null  0.01s user 0.00s system 96% cpu 0.015 total
```
