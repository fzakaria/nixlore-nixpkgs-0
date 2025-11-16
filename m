From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SBCL: Please retain the version
Date: Sun, 16 Nov 2025 18:49:36 +0000
Message-ID: <461856.c3539126473@nixpkgs.nixlore.dev>
In-Reply-To: <461856@nixpkgs.nixlore.dev>
References: <461856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461856#issuecomment-3539126473
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the comment says this is only done when there is no existing version file, i.e. when you override src with e.g. a fresh checkout from their git. Release tarballs already contain that file and should be unaffected. If you build sbcl from upstream git master directly, completely disregarding nix, this is what it creates for that file:
```console
$ cat version.lisp-expr 
;;; This file is auto-generated using generate-version.sh. Every time
;;; you re-run make.sh, this file will be overwritten if you are
;;; working from a Git checkout.
"2.5.10.102-46491fd60"
```
If you delete the `.git` folder and build again, you get this:
```console
$ sh make.sh
This is SBCL 2.5.4, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* "SBCL"
* rm -f *~ *.bak *.orig \#*\# .\#* texput.log *.fasl
rm -rf sbcl asdf "docstrings/"
rm -f  sbcl.html asdf.html
rm -f contrib-docs.texi-temp
rm -f package-locks.texi-temp
rm -f variables.texinfo
rm -f sbcl.ps asdf.ps sbcl.pdf asdf.pdf html-stamp tempfiles-stamp
rm -f asdf.aux asdf.cp asdf.cps asdf.fn asdf.fns asdf.ky asdf.log asdf.pg asdf.toc asdf.tp asdf.tps asdf.vr asdf.vrs sbcl.aux sbcl.cp sbcl.cps sbcl.fn sbcl.fns sbcl.ky sbcl.log sbcl.pg sbcl.toc sbcl.tp sbcl.tps sbcl.vr sbcl.vrs 
rm -f sbcl.info sbcl.info-* asdf.info
rm -rf *.include *.info *.pdf *~ *.cp *.fn *.ky *.log *.pg *.toc \
        *.tp *.vr *.aux *.eps *.png *.dvi *.ps *.txt *.fns \
        html-stamp sbcl-internals/
Can't 'git describe' SBCL source and version.lisp-expr is missing.
To fix this, either install git or create a fake version.lisp-expr file.
You can create a fake version.lisp-expr file like this:
    $ echo '"1.0.99.999"' > version.lisp-expr
```
So we have to make some kind of choice there.

Afai can tell the current nixos recipe is idiomatic.
