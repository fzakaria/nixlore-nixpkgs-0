From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sun, 26 Apr 2026 10:02:46 +0000
Message-ID: <513348.c4321778539@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4321778539
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For comparison, groff 1.23.0 from b12141ef619e0a9c1c84dc8c684040326f27cdcc:
```
$ ./result/bin/groff --version
GNU groff version 1.23.0
Copyright (C) 2022 Free Software Foundation, Inc.
GNU groff comes with ABSOLUTELY NO WARRANTY.
You may redistribute copies of groff and its subprograms
under the terms of the GNU General Public License.
For more information about these matters, see the file
named COPYING.

called subprograms:

GNU grops (groff) version 1.23.0
GNU troff (groff) version 1.23.0

$ zcat /run/current-system/sw/share/man/man5/configuration.nix.5.gz | time ./result/bin/groff -Tascii -man >/dev/null
./result/bin/groff -Tascii -man > /dev/null  1.60s user 0.03s system 135% cpu 1.205 total
```
