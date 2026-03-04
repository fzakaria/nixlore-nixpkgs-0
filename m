From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Update/octave packages
Date: Wed, 04 Mar 2026 14:27:44 +0000
Message-ID: <495985.c3997895610@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985#issuecomment-3997895610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tested the packages with
>
> ```
> nix shell --impure --expr  'with import ./. {}; octave.withPackages (p: with p;[ zeromq arduino sockets signal queueing quaternion octproj ocl netcdf miscellaneous instrument-control image-acquisition geometry general dicom])' --command octave --eval "pkg list"
> ```
I tested that too now, and it worked:
```
Package Name        | Version | Installation directory
--------------------+---------+-----------------------
           arduino  |  0.12.3 | .../share/octave/octave_packages/arduino-0.12.3
           control  |   3.6.1 | .../share/octave/octave_packages/control-3.6.1
             dicom  |   0.7.1 | .../share/octave/octave_packages/dicom-0.7.1
           general  |   2.1.4 | .../share/octave/octave_packages/general-2.1.4
          geometry  |   4.1.0 | .../share/octave/octave_packages/geometry-4.1.0
 image-acquisition  |   0.3.3 | .../octave_packages/image-acquisition-0.3.3
instrument-control  |  0.10.0 | .../octave_packages/instrument-control-0.10.0
           matgeom  |   1.2.4 | .../share/octave/octave_packages/matgeom-1.2.4
     miscellaneous  |   1.3.2 | .../octave/octave_packages/miscellaneous-1.3.2
            netcdf  |  1.0.19 | .../share/octave/octave_packages/netcdf-1.0.19
               ocl  |   1.2.4 | .../share/octave/octave_packages/ocl-1.2.4
           octproj  |   3.1.0 | .../share/octave/octave_packages/octproj-3.1.0
        quaternion  |   2.4.2 | .../octave/octave_packages/quaternion-2.4.2
          queueing  |   1.2.8 | .../share/octave/octave_packages/queueing-1.2.8
            signal  |   1.4.7 | .../share/octave/octave_packages/signal-1.4.7
           sockets  |   1.5.0 | .../share/octave/octave_packages/sockets-1.5.0
            zeromq  |   1.5.7 | .../share/octave/octave_packages/zeromq-1.5.7
17 packages installed
```
I also tested:
```sh
comm --check-order -3 <(basename -a pkgs/development/octave-modules/* | sort -u) <(basename -a $(dirname $(git grep -l 'broken = true' pkgs/development/octave-modules/)) | sort -u) | while read p; do
nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p;[ '"$p"' ])' --command octave --eval "pkg list"
done
```
And it worked too (with the 2 patches I just pushed):
```
Package Name        | Version | Installation directory
--------------------+---------+-----------------------
           arduino  |  0.12.3 | .../share/octave/octave_packages/arduino-0.12.3
instrument-control  |  0.10.0 | .../octave_packages/instrument-control-0.10.0
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         bim  |   1.1.8 | .../share/octave/octave_packages/bim-1.1.8
         fpl  |   1.3.5 | .../share/octave/octave_packages/fpl-1.3.5
         msh  |  1.0.12 | .../share/octave/octave_packages/msh-1.0.12
3 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       bsltl  |   1.3.1 | .../share/octave/octave_packages/bsltl-1.3.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         cgi  |   0.1.2 | .../share/octave/octave_packages/cgi-0.1.2
1 packages installed
Package Name    | Version | Installation directory
----------------+---------+-----------------------
communications  |   1.2.7 | .../octave/octave_packages/communications-1.2.7
        signal  |   1.4.7 | .../share/octave/octave_packages/signal-1.4.7
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     control  |   3.6.1 | .../share/octave/octave_packages/control-3.6.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    database  |   2.4.4 | .../share/octave/octave_packages/database-2.4.4
      struct  |  1.0.18 | .../share/octave/octave_packages/struct-1.0.18
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
   dataframe  |   1.2.0 | .../share/octave/octave_packages/dataframe-1.2.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       dicom  |   0.7.1 | .../share/octave/octave_packages/dicom-0.7.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
      divand  |   1.1.2 | .../share/octave/octave_packages/divand-1.1.2
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     doctest  |   0.8.1 | .../share/octave/octave_packages/doctest-0.8.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
   financial  |   0.5.4 | .../share/octave/octave_packages/financial-0.5.4
  statistics  |   1.8.0 | .../share/octave/octave_packages/statistics-1.8.0
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         fpl  |   1.3.5 | .../share/octave/octave_packages/fpl-1.3.5
1 packages installed
Package Name         | Version | Installation directory
---------------------+---------+-----------------------
fuzzy-logic-toolkit  |   0.6.2 | .../octave_packages/fuzzy-logic-toolkit-0.6.2
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
          ga  |  0.10.4 | .../share/octave/octave_packages/ga-0.10.4
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     general  |   2.1.4 | .../share/octave/octave_packages/general-2.1.4
1 packages installed
Package Name   | Version | Installation directory
---------------+---------+-----------------------
generate_html  |   0.3.3 | .../share/octave/octave_packages/generate_html-0.3.3
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    geometry  |   4.1.0 | .../share/octave/octave_packages/geometry-4.1.0
     matgeom  |   1.2.4 | .../share/octave/octave_packages/matgeom-1.2.4
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       image  |  2.18.2 | .../share/octave/octave_packages/image-2.18.2
1 packages installed
Package Name       | Version | Installation directory
-------------------+---------+-----------------------
image-acquisition  |   0.3.3 | .../octave_packages/image-acquisition-0.3.3
1 packages installed
Package Name        | Version | Installation directory
--------------------+---------+-----------------------
instrument-control  |  0.10.0 | .../octave_packages/instrument-control-0.10.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    interval  |   3.2.2 | .../share/octave/octave_packages/interval-3.2.2
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
          io  |   2.7.1 | .../share/octave/octave_packages/io-2.7.1
1 packages installed
Package Name    | Version | Installation directory
----------------+---------+-----------------------
linear-algebra  |   2.2.3 | .../octave/octave_packages/linear-algebra-2.2.3
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
        lssa  |   0.1.4 | .../share/octave/octave_packages/lssa-0.1.4
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    geometry  |   4.1.0 | .../share/octave/octave_packages/geometry-4.1.0
          io  |   2.7.1 | .../share/octave/octave_packages/io-2.7.1
     mapping  |   1.4.3 | .../share/octave/octave_packages/mapping-1.4.3
3 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     matgeom  |   1.2.4 | .../share/octave/octave_packages/matgeom-1.2.4
1 packages installed
Package Name   | Version | Installation directory
---------------+---------+-----------------------
miscellaneous  |   1.3.2 | .../share/octave/octave_packages/miscellaneous-1.3.2
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         msh  |  1.0.12 | .../share/octave/octave_packages/msh-1.0.12
     splines  |   1.3.5 | .../share/octave/octave_packages/splines-1.3.5
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         mvn  |   1.1.0 | .../share/octave/octave_packages/mvn-1.1.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         nan  |   3.7.0 | .../share/octave/octave_packages/nan-3.7.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     ncarray  |   1.0.6 | .../share/octave/octave_packages/ncarray-1.0.6
  statistics  |   1.8.0 | .../share/octave/octave_packages/statistics-1.8.0
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
      netcdf  |  1.0.19 | .../share/octave/octave_packages/netcdf-1.0.19
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       nurbs  |   1.4.4 | .../share/octave/octave_packages/nurbs-1.4.4
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         ocl  |   1.2.4 | .../share/octave/octave_packages/ocl-1.2.4
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     octclip  |   2.0.3 | .../share/octave/octave_packages/octclip-2.0.3
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     octproj  |   3.1.0 | .../share/octave/octave_packages/octproj-3.1.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
      optics  |   0.1.4 | .../share/octave/octave_packages/optics-0.1.4
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
 optiminterp  |   0.3.7 | .../share/octave/octave_packages/optiminterp-0.3.7
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
  quaternion  |   2.4.2 | .../share/octave/octave_packages/quaternion-2.4.2
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    queueing  |   1.2.8 | .../share/octave/octave_packages/queueing-1.2.8
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     control  |   3.6.1 | .../share/octave/octave_packages/control-3.6.1
      signal  |   1.4.7 | .../share/octave/octave_packages/signal-1.4.7
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     sockets  |   1.5.0 | .../share/octave/octave_packages/sockets-1.5.0
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     splines  |   1.3.5 | .../share/octave/octave_packages/splines-1.3.5
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
          io  |   2.7.1 | .../share/octave/octave_packages/io-2.7.1
  statistics  |   1.8.0 | .../share/octave/octave_packages/statistics-1.8.0
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         stk  |   2.8.1 | .../share/octave/octave_packages/stk-2.8.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
     strings  |   1.3.1 | .../share/octave/octave_packages/strings-1.3.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
      struct  |  1.0.18 | .../share/octave/octave_packages/struct-1.0.18
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
    symbolic  |   3.2.1 | .../share/octave/octave_packages/symbolic-3.2.1
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
         nan  |   3.7.0 | .../share/octave/octave_packages/nan-3.7.0
         tsa  |   4.6.3 | .../share/octave/octave_packages/tsa-4.6.3
2 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       video  |   2.1.3 | .../share/octave/octave_packages/video-2.1.3
1 packages installed
Package Name  | Version | Installation directory
--------------+---------+-----------------------
      zeromq  |   1.5.7 | .../share/octave/octave_packages/zeromq-1.5.7
1 packages installed
```
