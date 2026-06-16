From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.jupyterlab: Export as PDF
Date: Tue, 16 Jun 2026 12:09:44 +0000
Message-ID: <532300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532300
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if one could (optionally) enable the "File > Save and Export Notebook As > PDF" option in Jupyter Lab. Right now it shows a "500: Internal Server Error" page. Right now there seems to be no option to enable PDF export in [python-modules/jupyterlab](https://github.com/NixOS/nixpkgs/blob/d6df3513510aa548c83868fd22bfddd0a8c0a0d4/pkgs/development/python-modules/jupyterlab/default.nix) or [python-modules/nbconvert](https://github.com/NixOS/nixpkgs/blob/d6df3513510aa548c83868fd22bfddd0a8c0a0d4/pkgs/development/python-modules/nbconvert/default.nix).

If there are Markdown cells, the functionality requires `pandoc` to generate a *.tex file. It also requires `xetex` and a number of other LaTeX packages to compile the *.tex file. I exported an [example file](https://gist.github.com/haansn08/f8bbb71d41fdf5fd1f95d35de409b21e) and I could build it with following LaTeX setup:
```nix
let
  pkgs = import <nixpkgs> {};
  latex = pkgs.texliveMinimal.withPackages (ps: with ps; [
    xetex etoolbox
    tcolorbox pdfcol parskip caption float xcolor geometry
    amsmath upquote  eurosym iftex fontspec
    unicode-math fancyvrb grffile adjustbox hyperref titling
    booktabs enumitem ulem soul rsfs
    jknapltx # for mathrsfs.sty
  ]);
in pkgs.runCommandLocal "notebook.pdf" {
  src = pkgs.fetchurl {
    pname = "notebook.tex";
    url = "https://gist.githubusercontent.com/haansn08/f8bbb71d41fdf5fd1f95d35de409b21e/raw/67c0db3939ccc1a3218785e3bb96135aa200af25/notebook.tex";
    hash = "sha256-+yNs/6nMHKNgpg9yVw7fdAhHFO7rbJ1agxSKlUfxH2k=";
  };
  nativeBuildInputs = [ latex ];
}''
  xelatex $src
  mv *notebook.pdf $out
''
```
Is there an interest in having an optional PDF export option for jupyterlab?
@GaetanLepage @natsukium @thomasjm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532300
