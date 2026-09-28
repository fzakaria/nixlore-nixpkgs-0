From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Mon, 28 Sep 2026 11:19:13 +0000
Message-ID: <542483.c5868818898@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5868818898
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl @xworld21 How do you suggest to fix this annoying issue? `minted` needs to be updated for compatibility with Python 3.14. The update (version 3.8.0) was released just few days after texlive 2025 freeze, which is what's in nixpkgs now.

I'm currently regenerating `tlpdb.nix` with a snapshot from 2026-03-05, which is sufficient to get the fix. If you think, this the right approach, I'll submit a PR after the update finishes. Or shall we use a more recent snapshot? In any way, it would be nice to have this fixed in 26.11.

Reproducer:
```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") { } }:

let
  tex = pkgs.texliveSmall.withPackages (ps: with ps; [ minted latexmk ]);

  document = pkgs.writeText "document.tex" ''
    \documentclass{article}
    \usepackage{minted}

    \begin{document}

    \section*{Hello, minted}

    \begin{minted}{python}
    def fib(n):
        a, b = 0, 1
        for _ in range(n):
            a, b = b, a + b
        return a

    print([fib(i) for i in range(10)])
    \end{minted}

    \end{document}
  '';
in
pkgs.runCommand "minted-document" { nativeBuildInputs = [ tex ]; } ''
  export HOME=$(mktemp -d)
  cp ${document} document.tex
  latexmk -pdf -shell-escape -interaction=nonstopmode document.tex
  install -Dm644 document.pdf $out/document.pdf
''
```
