From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.leanblueprint: 0.0.18 -> 0.0.19
Date: Fri, 05 Dec 2025 07:55:57 +0000
Message-ID: <466113.c3615699363@nixpkgs.nixlore.dev>
In-Reply-To: <466113@nixpkgs.nixlore.dev>
References: <466113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466113#issuecomment-3615699363
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work. Tested the following commands in FLT ([this commit](https://github.com/ImperialCollegeLondon/FLT/commit/3365f27d067c4b02c684ea5d6a201a1c44abca00)) which contains a modestly sized blueprint.

Web export:
```
$ nix-shell -p leanblueprint -p texliveFull -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/c4a0223d61ce62078b03e24ba9761241ebe47b05.tar.gz --pure --command "leanblueprint web"
plasTeX version 3.1
..
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/report.py
 )..
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsmath.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsfonts.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsthm.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amssymb.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/hyperref.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/graphicx.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/cleveref.py
 )
 (loading package /nix/store/5nl7w710zq08sd1dmg9p39fg0d18cc18-python3.13-
   leanblueprint-0.0.19/lib/python3.13/site-
   packages/leanblueprint/Packages/blueprint.py
 (loading package /nix/store/4w82ah5lswd9r5xzra7bqz3k8nw9nawf-
   python3.13-plastexdepgraph-0.0.5/lib/python3.13/site-
   packages/plastexdepgraph/Packages/depgraph.py
 )
 (loading package /nix/store/qnssspq7d1l53kyxsx8m1xqhis1rj92f-python3.13-
   plastexshowmore-0.0.2/lib/python3.13/site-
   packages/plastexshowmore/Packages/showmore.py
 ) )..
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-packages/plasTeX/Packages/tikz-
   cd.py
 )
 (loading package /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/tikz.py
 ).. ( ./macro/common.tex ).. ( ./macro/web.tex )..............
 ( ./content.tex ). ( ./chapter/ch01introduction.tex ).....................
........... ( ./chapter/ch02reductions.tex )...............................
......................................... ( ./chapter/ch03freyreduction.tex
 )..............................................................
 ( ./chapter/ch04overview.tex )..........................................
 ( ./chapter/ch05automorphicformexample.tex )..............................
...........................................................................
...........................................................................
........... ( ./chapter/ch06automorphicrepresentations.tex )...............
.............. ( ./chapter/ch07exampleGLn.tex )............................
...............................................
 ( ./chapter/AdeleMiniproject.tex )........................................
...........................................................................
...........................................................................
...............................................
 ( ./chapter/HaarCharacterProject.tex )....................................
...........................................................................
.............................................................
 ( ./chapter/FujisakiProject.tex ).........................................
.......................... ( ./chapter/QuaternionAlgebraProject.tex )......
.................................................
 ( ./chapter/HeckeOperatorProject.tex )....................................
...........................................................................
..................................................
 ( ./chapter/chtopbestiary.tex )...........................................
...........................................................................
......................... ( ./chapter/biblio.tex )
WARNING: Could not find any file named: web.bbl
..
ERROR: Label 'Frey_curve_irreducible' could not be resolved
ERROR: Label 'ZHat.eq_zero_of_mul_eq_zero' could not be resolved
ERROR: Label 'MeasureTheory.mulEquivHaarChar_smul_preimage' could not be
   resolved
ERROR: Label 'addHaarScalarFactor.left_mul_eq_right_mul' could not be
   resolved
ERROR: Label 'nolean-compactopen-matrix' could not be resolved
ERROR: Label 'ContinuousMulEquiv.restrictedProductMatrixUnits' could not be
   resolved
INFO: Directing output files to directory: ../web/.
INFO: Importing templates from /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Renderers/PageTemplate
INFO: Importing templates from /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-packages/plasTeX/Renderers/HTML5
INFO: Using theme /nix/store/b8qm1aicmsjrwywp5xj7xlhvk8kz3gdr-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Renderers/HTML5/Themes/default
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh: line 1: gs: command not found
INFO: Using the imager "pdftoppm".
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh: line 1: which: command not found
INFO: Using the vector imager "dvisvgm".
 [ index.html [ sect0001.html ] [ ch_reductions.html
WARNING: Using default renderer for underline
WARNING: Bibliography item "mazur-torsion" has no entry
WARNING: Bibliography item "serreconj" has no entry
 ] [ ch_freyreduction.html
WARNING: Bibliography item "silverman1" has no entry
WARNING: Bibliography item "serreconj" has no entry
WARNING: Bibliography item "serreconj" has no entry
WARNING: Bibliography item "serreconj" has no entry
WARNING: Bibliography item "serreconj" has no entry
WARNING: Bibliography item "kwII" has no entry
 ] [ ch_overview.html
WARNING: Bibliography item "moret-bailly" has no entry
WARNING: Bibliography item "taylor-mero-cont" has no entry
WARNING: Bibliography item "toby-modularity" has no entry
WARNING: Bibliography item "blggt" has no entry
 ] [ sect0002.html ] [ sect0003.html ] [ sect0004.html ]
 [ Adele_miniproject.html ] [ Haar_char_project.html ]
 [ Fujisaki_project.html
WARNING: Bibliography item "voightbook" has no entry
 ] [ Quat_alg_project.html ] [ HeckeOperator_project.html ]
 [ ch_bestiary.html
WARNING: Bibliography item "cf" has no entry
WARNING: Bibliography item "serre-galcoh" has no entry
WARNING: Bibliography item "serre-galcoh" has no entry
WARNING: Bibliography item "serre-galcoh" has no entry
WARNING: Bibliography item "serre-galcoh" has no entry
WARNING: Bibliography item "serre-galcoh" has no entry
WARNING: Bibliography item "cf" has no entry
WARNING: Bibliography item "corvallis1" has no entry
WARNING: Bibliography item "corvallis1" has no entry
WARNING: Bibliography item "corvallis2" has no entry
WARNING: Bibliography item "mazur-torsion" has no entry
WARNING: Bibliography item "moret-bailly" has no entry
 ] [ sect0005.html ] ]pre-processing DVI file (format version 2)
processing page 1
  graphic size: 86.611302pt x 60.874286pt (30.440391mm x 21.394864mm)
  output written to img0.svg
1 of 1 page converted in 0.449682 seconds
.
```
And the PDF export:
```
$ nix-shell -p leanblueprint -p texliveFull -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/c4a0223d61ce62078b03e24ba9761241ebe47b05.tar.gz --pure --command "leanblueprint pdf"
Rc files read:
  latexmkrc
Latexmk: This is Latexmk, John Collins, 15 June 2025. Version 4.87.
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /home/niklash/FLT/blueprint/print/print.aux
  print.tex
Category 'changed_user':
  print.tex
Category 'never_run':
  pdflatex
Category 'no_dest':
  pdflatex

------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'xelatex -synctex=1  -recorder -output-directory="/home/niklash/FLT/blueprint/print"  "print.tex"'
------------
This is XeTeX, Version 3.141592653-2.6-0.999997 (TeX Live 2025/nixos.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
(./print.tex
LaTeX2e <2025-06-01> patch level 1
L3 programming layer <2025-06-09>
[..]
Output written on /home/niklash/FLT/blueprint/print/print.pdf (80 pages).
SyncTeX written on /home/niklash/FLT/blueprint/print/print.synctex.gz.
Transcript written on /home/niklash/FLT/blueprint/print/print.log.
Latexmk: Getting log file '/home/niklash/FLT/blueprint/print/print.log'
Latexmk: Examining '/home/niklash/FLT/blueprint/print/print.fls'
Latexmk: Examining '/home/niklash/FLT/blueprint/print/print.log'
Latexmk: Found input bbl file '/home/niklash/FLT/blueprint/print/print.bbl'
Latexmk: Log file says output to '/home/niklash/FLT/blueprint/print/print.pdf'
Latexmk: Using bibtex to make bibliography file(s).
  ===Source file '/home/niklash/FLT/blueprint/print/print.bbl' for 'pdflatex'
Latexmk: Found bibliography file(s):
  ./FLT.bib
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 3 reference(s)
  Latex found 2 multiply defined reference(s)
Latexmk: ====Undefined refs and citations with line #s in .tex file:
  Label `NumberField.instCompactSpaceAdicCompletionIntegers' multiply defined
  Label `NumberField.instCompactSpaceAdicCompletionIntegers@cref' multiply defined
  Reference `addHaarScalarFactor.left_mul_eq_right_mul' on page 57 undefined on input line 212
  Reference `nolean-U1-coset-decomposition' on page 68 undefined on input line 560
  Reference `mazur' on page 77 undefined on input line 233
Latexmk: All targets (/home/niklash/FLT/blueprint/print/print.pdf) are up-to-date
```
## Disclaimer

The tool has never worked as a standalone binary and needs the PYTHONPATH set by a devshell (which happens when using `nix-shell` and not `nix shell`). This is because of a cyclic import between leanblueprint and plastex. The error that you get if you don't have PYTHONPATH set to include leanblueprint is:
```
ERROR: Loading package "..." raised exception ModuleNotFoundError :
   No module named 'leanblueprint'
```
