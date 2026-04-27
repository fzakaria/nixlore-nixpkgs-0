From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 12:53:53 +0000
Message-ID: <513348.c4327116241@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4327116241
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After identifying that the issue is likely with grotty (see below) I found an existing [thread on the upstream mailing list](https://lists.gnu.org/archive/html/groff/2026-03/msg00087.html) as well as an issue in the [upstream bug tracker](https://savannah.gnu.org/bugs/?68145).

For me the pipeline that is run includes `preconv`, `troff`, and `grotty`:
```
% groff -Tascii -V -W all -man ~tmp/configuration.nix.5
preconv -eutf-8 /Users/afh/Downloads/configuration.nix.5 | troff -Wall -man -Tascii | grotty
```
Comparing the time of the individual commands in the pipeline from groff 1.24.1 and groff 1.23.0 (see below) my tests show that `troff` has decreased in performance by about half a second, while `grotty` has decreased in performance by more than 6 seconds.

Using groff 1.24.1
```
% time preconv -eutf-8 /Users/afh/Downloads/configuration.nix.5 > s1
preconv -eutf-8 /Users/afh/Downloads/configuration.nix.5 > s1  0,38s user 0,02s system 98% cpu 0,400 total
% time troff -Wall -Tascii -man < s1 > s2
troff -Wall -Tascii -man < s1 > s2  2,51s user 0,03s system 99% cpu 2,545 total
% time grotty < s2 > s3
grotty < s2 > s3  7,77s user 0,14s system 99% cpu 7,915 total
```
Using groff 1.23.0
```
% time preconv -eutf-8 /Users/afh/Downloads/configuration.nix.5 > s1
preconv -eutf-8 /Users/afh/Downloads/configuration.nix.5 > s1  0,38s user 0,01s system 98% cpu 0,399 total
% time troff -Wall -Tascii -man < s1 > s2
troff -Wall -Tascii -man < s1 > s2  1,95s user 0,02s system 99% cpu 1,976 total
% time grotty < s2 > s3
grotty < s2 > s3  1,01s user 0,03s system 99% cpu 1,048 total
```
