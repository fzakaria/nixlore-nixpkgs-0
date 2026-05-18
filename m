From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 18 May 2026 23:42:21 +0000
Message-ID: <516273.c4483189395@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#issuecomment-4483189395
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be able to do the actual update if given the attribute.

To be sure it works:

- [ ] figure out how the bot finds attributes, to ensure it'll find them
- [ ] ~~test with non-lix and without my settings, since I assume they are what is causing the below failure~~
  - it seems to correctly find the new hash and update it, not sure why it fails, might be a result of the drv setup?
- [ ] figure out what else about the drvs needs to change to get it to succeed
```command
❯ nix run github:nix-community/nixpkgs-update -- update "python3Packages.pysdl3.passthru.docfiles.Linux 0.9.11b0 0.9.11b1"                                                                                     warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: ignoring untrusted flake configuration setting 'extra-substituters', pass '--accept-flake-config' to trust it (may allow the flake to gain root, see the nix.conf manual page)
warning: ignoring untrusted flake configuration setting 'extra-trusted-public-keys', pass '--accept-flake-config' to trust it (may allow the flake to gain root, see the nix.conf manual page)
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: dynamic attributes are not allowed within recursive attrsets, because they would be evaluated separately from the other recursive attributes. Use --extra-deprecated-features rec-set-dynamic-attrs to disable this error.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/stdenv/linux/default.nix:307:7:
            306|         perl patchelf linuxHeaders gnum4 bison libidn2 libunistring;
            307|       ${localSystem.libc} = getLibc prevStage;
               |       ^
            308|       gcc-unwrapped =
warning: \. is an ill-defined escape. You can drop the \ and simply write . instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/build-support/trivial-builders.nix:665:93:
            664|               inherit value;
            665|               name = lib.head (builtins.match "${builtins.storeDir}/[${nixHashChars}]+-(.*)\.drv" name);
               |                                                                                             ^
            666|             })
warning: Whitespace in a ''-string will be stripped even if the string only has a single line, which is most likely not the intent of the code. To fix this, remove the whitespace or replace the string with " instead. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/haskell-modules/configuration-nix.nix:328:16:
            327|     ];
            328|     prePatch = '' sed -i -e "/Extra-Lib-Dirs/d" -e "/Include-Dirs/d" "hcwiid.cabal" '';
               |                ^
            329|   }) super.hcwiid;
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/libraries/gmp/6.x.nix:70:7:
             69|     longDescription =
             70|       '' GMP is a free library for arbitrary precision arithmetic, operating
               |       ^
             71|          on signed integers, rational numbers, and floating point numbers.
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/libraries/glibc/common.nix:255:7:
            254|     longDescription =
            255|       '' Any Unix-like operating system needs a C library: the library which
               |       ^
            256|          defines the "system calls" and other basic facilities such as
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/compilers/gcc/11/default.nix:133:9:
            132|         (
            133|         '' echo "fixing the \`GLIBC_DYNAMIC_LINKER', \`UCLIBC_DYNAMIC_LINKER', and \`MUSL_DYNAMIC_LINKER' macros..."
               |         ^
            134|            for header in "gcc/config/"*-gnu.h "gcc/config/"*"/"*.h
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/lib/lists.nix:1752:5:
           1751|   crossLists = warn
           1752|     ''lib.crossLists is deprecated, use lib.mapCartesianProduct instead.
               |     ^
           1753|
warning: \. is an ill-defined escape. You can drop the \ and simply write . instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/build-support/trivial-builders/default.nix:715:93:
            714|               inherit value;
            715|               name = lib.head (builtins.match "${builtins.storeDir}/[${nixHashChars}]+-(.*)\.drv" name);
               |                                                                                             ^
            716|             })
warning: \/ is an ill-defined escape. You can drop the \ and simply write / instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/lib/meta.nix:186:33:
            185|       "lib.meta.getExe': The second argument is of type ${typeOf y}, but it should be a string instead.";
            186|     assert assertMsg (match ".*\/.*" y == null)
               |                                 ^
            187|       "lib.meta.getExe': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/development/compilers/gcc/default.nix:309:9:
            308|         (
            309|         '' echo "fixing the {GLIBC,UCLIBC,MUSL}_DYNAMIC_LINKER macros..."
               |         ^
            310|            for header in "gcc/config/"*-gnu.h "gcc/config/"*"/"*.h
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/development/libraries/glibc/common.nix:279:7:
            278|     longDescription =
            279|       '' Any Unix-like operating system needs a C library: the library which
               |       ^
            280|          defines the "system calls" and other basic facilities such as
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/development/libraries/gmp/6.x.nix:68:7:
             67|     longDescription =
             68|       '' GMP is a free library for arbitrary precision arithmetic, operating
               |       ^
             69|          on signed integers, rational numbers, and floating point numbers.
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/development/libraries/libmpc/default.nix:30:7:
             29|     longDescription =
             30|       '' GNU MPC is a C library for the arithmetic of complex numbers with
               |       ^
             31|          arbitrarily high precision and correct rounding of the result.  It is
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/tools/compression/xz/default.nix:66:7:
             65|     longDescription =
             66|       '' XZ Utils is free general-purpose data compression software with high
               |       ^
             67|          compression ratio.  XZ Utils were written for POSIX-like systems,
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/tools/compression/gzip/default.nix:57:7:
             56|     longDescription =
             57|       ''gzip (GNU zip) is a popular data compression program written by
               |       ^
             58|         Jean-loup Gailly for the GNU project.  Mark Adler wrote the
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/tools/text/gnupatch/default.nix:48:7:
             47|     longDescription =
             48|       '' GNU Patch takes a patch file containing a difference listing
               |       ^
             49|          produced by the diff program and applies those differences to one or
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/applications/version-management/git/default.nix:241:13:
            240|                      --prefix PATH : "${svn.out}/bin" ''
            241|        else '' # replace git-svn by notification script
               |             ^
            242|         notSupported $out/libexec/git-core/git-svn
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/applications/version-management/git/default.nix:254:36:
            253|
            254|    + lib.optionalString withManual ''# Install man pages
               |                                    ^
            255|        make -j $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/tools/compression/brotli/default.nix:58:7:
             57|     longDescription =
             58|       ''  Brotli is a generic-purpose lossless compression algorithm that
               |       ^
             59|           compresses data using a combination of a modern variant of the LZ77
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/yd260vlv70321pcq2mx7g8lx62h43n20-source/pkgs/tools/archivers/sharutils/default.nix:69:7:
             68|     longDescription =
             69|       '' GNU shar makes so-called shell archives out of many files, preparing
               |       ^
             70|          them for transmission by electronic mail services.  A shell archive
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/tools/compression/xz/default.nix:58:7:
             57|     longDescription =
             58|       '' XZ Utils is free general-purpose data compression software with high
               |       ^
             59|          compression ratio.  XZ Utils were written for POSIX-like systems,
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/tools/misc/help2man/default.nix:50:7:
             49|     longDescription =
             50|       '' help2man produces simple manual pages from the ‘--help’ and
               |       ^
             51|          ‘--version’ output of other commands.
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/libraries/libmpc/default.nix:30:7:
             29|     longDescription =
             30|       '' GNU MPC is a C library for the arithmetic of complex numbers with
               |       ^
             31|          arbitrarily high precision and correct rounding of the result.  It is
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/tools/compression/gzip/default.nix:56:7:
             55|     longDescription =
             56|       ''gzip (GNU zip) is a popular data compression program written by
               |       ^
             57|         Jean-loup Gailly for the GNU project.  Mark Adler wrote the
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/tools/text/gnupatch/default.nix:47:7:
             46|     longDescription =
             47|       '' GNU Patch takes a patch file containing a difference listing
               |       ^
             48|          produced by the diff program and applies those differences to one or
warning: dynamic attributes are not allowed within recursive attrsets, because they would be evaluated separately from the other recursive attributes. Use --extra-deprecated-features rec-set-dynamic-attrs to disable this error.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/development/compilers/ghc/8.10.7-binary.nix:198:3:
            197|   # the final install location.
            198|   ${libEnvVar} = libPath;
               |   ^
            199|
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/applications/version-management/git/default.nix:242:13:
            241|                      --prefix PATH : "${svn.out}/bin" ''
            242|        else '' # replace git-svn by notification script
               |             ^
            243|         notSupported $out/libexec/git-core/git-svn
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/applications/version-management/git/default.nix:255:36:
            254|
            255|    + lib.optionalString withManual ''# Install man pages
               |                                    ^
            256|        make -j $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/tools/compression/brotli/default.nix:62:7:
             61|     longDescription =
             62|       ''  Brotli is a generic-purpose lossless compression algorithm that
               |       ^
             63|           compresses data using a combination of a modern variant of the LZ77
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/tools/archivers/sharutils/default.nix:66:7:
             65|     longDescription =
             66|       '' GNU shar makes so-called shell archives out of many files, preparing
               |       ^
             67|          them for transmission by electronic mail services.  A shell archive
warning: Whitespace calculations for indentation stripping in a multiline ''-string include the first line, so putting text on it will effectively disable all indentation stripping. To fix this, simply break the line right after the string starts. Use --extra-deprecated-features broken-string-indentation to silence this warning.
         at /nix/store/9v3w46p1az5wma1myba528sxjaavqgyj-source/pkgs/os-specific/linux/shadow/default.nix:49:5:
             48|   postPatch =
             49|     ''sed 's/^\(s[ug]idperms\) = [0-9]755/\1 = 0755/' -i src/Makefile.am
               |     ^
             50|     '';
[options] github_user: r-ryantm, pull_request: NO, batch_update: NO, calculate_outpaths: NO, cve_report: NO, nixpkgs-review: NO, nixpkgs_dir: "/home/alfarel/projects/forks/nixpkgs", use attrpath: NO
For attrpath python3Packages.pysdl3.passthru.docfiles.Linux, using log file: /run/user/1000/nixpkgs-update/python3Packages.pysdl3.passthru.docfiles.Linux/2026-05-18.log
python3Packages.pysdl3.passthru.docfiles.Linux 0.9.11b0 -> 0.9.11b1
attrpath: python3Packages.pysdl3.passthru.docfiles.Linux
[version]
stderr did not split as expected full stderr was:
warning: unknown experimental feature 'pipe-operator'
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: unknown setting 'warn-import-from-derivation'
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
this derivation will be built:
  /nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv
building '/nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv'...
structuredAttrs is enabled

trying https://github.com/Aermoss/PySDL3/releases/download/v0.9.11b1/Linux-Docs.py
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100 441.5k 100 441.5k   0      0  2.36M      0                              0
error: hash mismatch in fixed-output derivation '/nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv':
           likely URL: (unknown)
            specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
                  got: sha256-7Uc1kfbfizpRmAr5h3rpTX565wvbZfbbbYcJh9s96DY=
        expected path: /nix/store/mjz9qsgh7fkm9z5y0kclgn1n6vk25zdl-Linux-Docs.py
             got path: /nix/store/qakp5dzm0077rx319d2lc7bg5mznzyzf-Linux-Docs.py
stderr did not split as expected full stderr was:
warning: unknown experimental feature 'pipe-operator'
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: unknown setting 'warn-import-from-derivation'
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: attribute 'originalSrc' in selection path 'python3Packages.pysdl3.passthru.docfiles.Linux.originalSrc' not found
stderr did not split as expected full stderr was:
warning: unknown experimental feature 'pipe-operator'
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: unknown setting 'warn-import-from-derivation'
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
these 2 derivations will be built:
  /nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv
  /nix/store/r7hvb2jlbf2ngg1svf61hirx5yivifpa-Linux-Docs.py-0.9.11b1.drv
building '/nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv'...
structuredAttrs is enabled

trying https://github.com/Aermoss/PySDL3/releases/download/v0.9.11b1/Linux-Docs.py
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100 441.5k 100 441.5k   0      0  2.92M      0                              0
error: hash mismatch in fixed-output derivation '/nix/store/kpvl69ncl10n69l15zp4pwvwpw2g7y9p-Linux-Docs.py.drv':
           likely URL: (unknown)
            specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
                  got: sha256-7Uc1kfbfizpRmAr5h3rpTX565wvbZfbbbYcJh9s96DY=
        expected path: /nix/store/mjz9qsgh7fkm9z5y0kclgn1n6vk25zdl-Linux-Docs.py
             got path: /nix/store/qakp5dzm0077rx319d2lc7bg5mznzyzf-Linux-Docs.py
error: 1 dependencies of derivation '/nix/store/r7hvb2jlbf2ngg1svf61hirx5yivifpa-Linux-Docs.py-0.9.11b1.drv' failed to build

[result] Failed to update python3Packages.pysdl3.passthru.docfiles.Linux 0.9.11b0 -> 0.9.11b1
```
~~We could also just merge and test in production :) (it shouldn't break anything, at least).~~
