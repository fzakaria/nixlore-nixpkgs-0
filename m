From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: 25.04 -> 25.12
Date: Tue, 10 Feb 2026 14:40:34 +0000
Message-ID: <479302.c3878076346@nixpkgs.nixlore.dev>
In-Reply-To: <479302@nixpkgs.nixlore.dev>
References: <479302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479302#issuecomment-3878076346
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this PR (25.04 continues to work) , I observe pdflatex crashes when processing any .tex files.
> 
> Installing the previous package or switching to texlive fixes the issue for me, but I wanted to give a heads-up, in case it's not just 'me' :)
> 
> ```
> pdflatex /tmp/tmp_thankyou.tex
> 
> This is pdfTeX, Version 3.141592653-2.6-1.40.28 (MiKTeX 25.12) (preloaded format=pdflatex.fmt)
>  restricted \write18 enabled.
> Segmentation fault         (core dumped) pdflatex /tmp/tmp_thankyou.tex
> ```
> 
> dmesg:
> 
> ```
> [50220.015394] traps: pdflatex[21850] general protection fault ip:560274806e11 sp:7fff9ac34ac0 error:0 in miktex-pdftex[91e11,5602747d9000+186000]
> [50335.137891] traps: miktex-pdftex[21977] general protection fault ip:7f0e63aadf4c sp:7ffec89f0c78 error:0 in libmiktex-texmf.so.4.8.0[17f4c,7f0e63aa5000+37000]
> [50345.741474] traps: pdflatex[22004] general protection fault ip:56165c390e11 sp:7fff5d30c470 error:0 in miktex-pdftex[91e11,56165c363000+186000]
> [50353.454063] traps: pdflatex[22036] general protection fault ip:563bd4e8fe11 sp:7ffde2d6aad0 error:0 in miktex-pdftex[91e11,563bd4e62000+186000]
> ```

Fixed in https://github.com/NixOS/nixpkgs/pull/489104
