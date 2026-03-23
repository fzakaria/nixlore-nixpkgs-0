From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plastexshowmore: 0.1.0 -> 0.0.2
Date: Mon, 23 Mar 2026 16:43:46 +0000
Message-ID: <496096.c4112066764@nixpkgs.nixlore.dev>
In-Reply-To: <496096@nixpkgs.nixlore.dev>
References: <496096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496096#issuecomment-4112066764
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this change is working with `leanblueprint`. Tested by compiling the blueprint in [this revision of FLT](https://github.com/ImperialCollegeLondon/FLT/commit/002a19bf7f039c8521acd654a0d6d5a1330a89c4) using the following nix-shell
```
let
  nixpkgs = fetchTarball {
    url = "https://github.com/r-ryantm/nixpkgs/archive/155747e9169bf9fa3cb6f5fc5d4de6d78764c497.tar.gz";
    sha256 = "sha256:0jnl7z4a22xxidljj14j4hnk6hac9rs1y08n5p8kag1ph3r2z1pl";
  };
  pkgs = import nixpkgs { };
in
{
  shell = pkgs.mkShell {
    packages = with pkgs; [
      texliveFull
      leanblueprint
    ];
  };
}
```
Building the blueprint with `leanblueprint web` (which I confirmed depends on plastexshowmore 0.0.2) succeeds.

Here's the log from the build for good measure
```
plasTeX version 3.1
..
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/report.py
 )..
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsmath.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsfonts.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amsthm.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/amssymb.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/hyperref.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/graphicx.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Packages/cleveref.py
 )
 (loading package /nix/store/xm190r30s97qpvcdlfj9nkd94r3hk0h4-python3.13-
   leanblueprint-0.0.20/lib/python3.13/site-
   packages/leanblueprint/Packages/blueprint.py
 (loading package /nix/store/3jaqqkvn1p9qy1kgjadafhjk9vsvhx57-python3.13-
   plastexdepgraph-0.0.5/lib/python3.13/site-
   packages/plastexdepgraph/Packages/depgraph.py
 )
 (loading package /nix/store/di4hpp387zk9hv9fwk06gyrzdsjnrs20-python3.13-
   plastexshowmore-0.0.2/lib/python3.13/site-
   packages/plastexshowmore/Packages/showmore.py
 ) )..
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-packages/plasTeX/Packages/tikz-
   cd.py
 )
 (loading package /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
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
 ( ./chapter/FrobeniusProject.tex )........................................
........................................................
 ( ./chapter/AdeleMiniproject.tex )........................................
...........................................................................
...........................................................................
...............................................
 ( ./chapter/HaarCharacterProject.tex )....................................
...........................................................................
..............................................................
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
ERROR: Label 'MeasureTheory.addEquivAddHaarChar_eq_ringHaarChar_det' could
   not be resolved
ERROR: Label 'MeasureTheory.addEquivAddHaarChar_eq_ringHaarChar_det' could
   not be resolved
ERROR: Label 'MeasureTheory.mulEquivHaarChar_smul_preimage' could not be
   resolved
ERROR: Label 'MeasureTheory.addEquivAddHaarChar_eq_ringHaarChar_det' could
   not be resolved
ERROR: Label 'addHaarScalarFactor.left_mul_eq_right_mul' could not be
   resolved
ERROR: Label 'nolean-compactopen-matrix' could not be resolved
ERROR: Label 'ContinuousMulEquiv.restrictedProductMatrixUnits' could not be
   resolved
INFO: Directing output files to directory: ../web/.
INFO: Importing templates from /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Renderers/PageTemplate
INFO: Importing templates from /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-packages/plasTeX/Renderers/HTML5
INFO: Using theme /nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-
   python3.13-plasTeX-3.1/lib/python3.13/site-
   packages/plasTeX/Renderers/HTML5/Themes/default
/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh: line 1: gs: command not found
INFO: Using the imager "pdftoppm".
which: no pdf2svg in (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin:/nix/store/9zzhrdpspvdbvgh5z2bwxkhn695aqsfh-python3.13-plasTeX-3.1/bin:/nix/store/8lbq39nnd8xnz73hclf3pzynrmxb71c8-python3.13-unidecode-1.4.0/bin:/nix/store/xm190r30s97qpvcdlfj9nkd94r3hk0h4-python3.13-leanblueprint-0.0.20/bin:/nix/store/kddx44aylr3s2vpqzp4n6l48vqajamfy-python3.13-markdown-it-py-4.0.0/bin:/nix/store/xi7zkfs5dm3s7spplqzyxcg0ih7375dc-python3.13-pygments-2.19.2/bin:/nix/store/7702aa0kgd10j5n0v2gxdp7xdg542c4h-python3.13-rich-click-1.9.5/bin:/nix/store/swibh67af55w3pxsjlksyxfihamf9i2z-git-minimal-2.53.0/bin:/nix/store/0nxvi9r5ymdlr2p24rjj9qzyms72zld1-bash-interactive-5.2p37/bin:/nix/store/a39cjm4s5yhfq1bkzb0fnzjcf6ds91ra-texlive-2025-env/bin:/nix/store/590yx3aynyhs48jyk8ip37fk1mjqfhkb-patchelf-0.15.2/bin:/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin:/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/bin:/nix/store/2c48s343k15i0cmwb9cp1vi6randmzcw-glibc-2.42-51-bin/bin:/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin:/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/bin:/nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin:/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/bin:/nix/store/icrrz26xbyp293kagrlkab1bhc6gra0r-diffutils-3.12/bin:/nix/store/wv7qq5yb8plyhxji9x3r5gpkyfm2kf29-gnused-4.9/bin:/nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/bin:/nix/store/gf7b4yz4vhd0y2hnnrimhh875ghwzzzj-gawk-5.3.2/bin:/nix/store/isva9q9zx3frx6hh6cnpihh1kd2bx6bk-gnutar-1.35/bin:/nix/store/w1n7yp2vnldr395hbwbcaw9sflh413bm-gzip-1.14/bin:/nix/store/x8l7qzpab2gpdrp89g48mxlrsiz4f0gm-bzip2-1.0.8-bin/bin:/nix/store/0xw6y53ijaqwfd9c99wyaqiinychzv1f-gnumake-4.4.1/bin:/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin:/nix/store/8y5jm97n4lyw80gh71yihghbhqc11fdz-patch-2.8/bin:/nix/store/27fx8p4k6098wan3zahdbyj79ndcn03z-xz-5.8.2-bin/bin:/nix/store/p3j7lphwlci13f9w2v4rav6rbvpi80li-file-5.45/bin:/run/wrappers/bin:/home/niklash/.nix-profile/bin:/nix/profile/bin:/home/niklash/.local/state/nix/profile/bin:/etc/profiles/per-user/niklash/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/niklash/.cargo/bin:/home/niklash/.krew/bin)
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
 [ Frobenius_project.html ] [ Adele_miniproject.html ]
 [ Haar_char_project.html
WARNING: Bibliography item
   "MeasureTheory.addEquivAddHaarChar_eq_ringHaarChar_det" has no entry
 ] [ Fujisaki_project.html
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
1 of 1 page converted in 0.334779 seconds
.
```
