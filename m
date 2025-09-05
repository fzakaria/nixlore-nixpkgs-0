From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cfitsio: 4.4.1 -> 4.6.2
Date: Fri, 05 Sep 2025 15:20:46 +0000
Message-ID: <440450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440450
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enabled testing and utility tools
- Split outputs
- Switched to cmake*
- Removed darwin patch (it could not be applied anymore)*
- Added patch for pkg-config file fixing paths
- Added updateScript

*) If someone could confirm successful cmake build on Darwin that would be great.

[Changelog](https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/docs/changes.txt)

Changelog since 4.4.1
```
Version 4.6.2 - Mar 2025

  - Updated autotools configure script to use AM_MAINTAINER_MODE;
    disables automatic regeneration of the build system unless
    configure is invoked with '--enable-maintainer-mode'

Version 4.6.1 - Mar 2025

  - Updated CMake configuration to use GNUInstallDirs module and to
    use CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR; fixes bug
    in 4.6.0 that led to an empty 'includedir' in cfitsio.pc

  - Updated autotools config files

Version 4.6.0 - Mar 2025

  - Improved the empty primary data test performed in fits_open_file.
  
  - Correction to eval_defs.h typedefs to allow for compilation on old
    gcc compilers.
    
  - The fitsverify utility tool now distinguishes between alternate
    coordinate systems when testing positions of WCSAXES keywords.
    
  - Updates made for greater C23 compatibility as required for gcc-15.
  
  - Possible memory vulnerabilities patched.  Our thanks
    to Doyensec for reporting this.
       
  - Fix to a possible heap buffer overflow in a utility tool.  Our 
    thanks to TeamH4C for reporting this.
 
  - Negative size parameter vulnerability patched in utility
    tool.  Our thanks to TeamH4C for reporting this.
                   
Version 4.5.0 - Aug 2024

  - Conversion of CFITSIO configure/build files to better conform with
    automake and libtool.

  - Bug fix for case of bit column output in string format on clang
    compilers with high optimization.
    
  - Added compiler macro support to improve builds on loongarch64 and on
    Gnu/Hurd kernels. 
  
  - Bug fix to fitsverify utility.
```
**Notably 4.6.0 includes security fixes:**

>  - Possible memory vulnerabilities patched.  Our thanks
>    to Doyensec for reporting this.
>
>  - Fix to a possible heap buffer overflow in a utility tool.  Our
>    thanks to TeamH4C for reporting this.
>
>  - Negative size parameter vulnerability patched in utility
>    tool.  Our thanks to TeamH4C for reporting this.

Resulting files
```console
$ find -L result*  -type f
result/lib/libcfitsio.so
result/lib/libcfitsio.so.4.6.2
result/lib/libcfitsio.so.10
result-bin/bin/fitsverify
result-bin/bin/fitscopy
result-bin/bin/fpack
result-bin/bin/funpack
result-bin/bin/imcopy
result-dev/nix-support/propagated-build-inputs
result-dev/lib/cmake/cfitsio/cfitsioTargets.cmake
result-dev/lib/cmake/cfitsio/cfitsioConfig.cmake
result-dev/lib/cmake/cfitsio/cfitsioTargets-release.cmake
result-dev/lib/cmake/cfitsio/cfitsioConfigVersion.cmake
result-dev/lib/pkgconfig/cfitsio.pc
result-dev/include/fitsio2.h
result-dev/include/longnam.h
result-dev/include/cfitsio_export.h
result-dev/include/fitsio.h
result-doc/share/doc/cfitsio/fitsio.pdf
result-doc/share/doc/cfitsio/cfitsio.pdf
result-doc/share/doc/cfitsio/quick.pdf
result-doc/share/doc/cfitsio/fpackguide.pdf
```
## Things done

- Built on platform:
  - [x] x86_64-linux (also built gdal, gnuastro, kstars and nufraw (covering projects using cmake and autotools)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440450
base-commit: e6994e195e71b3ba6c57f1c38c79deea33599a07
