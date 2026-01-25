From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-12 -> 7.1.2-13
Date: Sun, 25 Jan 2026 09:56:14 +0000
Message-ID: <482404.c3796338988@nixpkgs.nixlore.dev>
In-Reply-To: <482404@nixpkgs.nixlore.dev>
References: <482404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482404#issuecomment-3796338988
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, *what the hell*???
```
nixpkgs on  HEAD (7390f30) [!]
❯  jj show @

Commit ID: d2eb7a091135dad94f7389c1cee3c02c2471d566
Change ID: ukzwmlnpolzlovyymxwlspxqlyuyqxuz
Author   : faukah <fau@faukah.com> (3 days ago)
Committer: faukah <fau@faukah.com> (4 minutes ago)

    imagemagick: 7.1.2-12 -> 7.1.2-13

pkgs/applications/graphics/ImageMagick/default.nix --- Nix
 85                                                                    85
 86 stdenv.mkDerivation (finalAttrs: {                                 86 stdenv.mkDerivation (finalAttrs: {
 87   pname = "imagemagick";                                           87   pname = "imagemagick";
 88   version = "7.1.2-12";                                            88   version = "7.1.2-13";
 89                                                                    89
 90   src = fetchFromGitHub {                                          90   src = fetchFromGitHub {
 91     owner = "ImageMagick";                                         91     owner = "ImageMagick";
 92     repo = "ImageMagick";                                          92     repo = "ImageMagick";
 93     tag = finalAttrs.version;                                      93     tag = finalAttrs.version;
 94     hash = "sha256-0X8Zpr4frknRbWzAu1nprok2ceScTHV8d4+ktnBpQF0=";  94     hash = "sha256-RFiE23VW8AbVb7iglxjQMT6njDw+P7vLW6+nSKqN0p8=";
 95   };                                                               95   };
 96                                                                    96
 97   outputs = [                                                      97   outputs = [


nixpkgs on  HEAD (7390f30) [!]
❯  nix build .#imagemagick; ./result/bin/magick --version

Version: ImageMagick 7.1.2-11 Q16-HDRI x86_64 3f47b60c0:20251211 https://imagemagick.org
Copyright: (C) 1999 ImageMagick Studio LLC
License: https://imagemagick.org/script/license.php
Features: Cipher DPC HDRI OpenMP(4.5)
Delegates (built-in): bzlib cairo djvu fftw fontconfig freetype heic jng jp2 jpeg jxl lcms lqr openexr pangocairo png raqm raw rsvg tiff webp x xml zlib zstd
Compiler: gcc (15.2)
```
cherrypicking onto master *also* gets me `7.1.2-11` now?
