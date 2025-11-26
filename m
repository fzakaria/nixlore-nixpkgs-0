From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Wed, 26 Nov 2025 17:34:24 +0000
Message-ID: <458729.c3582476917@nixpkgs.nixlore.dev>
In-Reply-To: <458729@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#issuecomment-3582476917
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To close the aarch64-darwin thread, I had a friend test the PR on their aarch64-darwin machine and they got the same results I did on amd64-linux, everything compiled and all tests in `octavePackages.video` passed.
```
Sourcing write-required-octave-packages-hook.sh
Using writeRequiredOctavePackagesPhase
Running phase: unpackPhase
unpacking source archive /nix/store/gn4x1mmqhyqv2nd9gjd70qcac03xyzav-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
/private/tmp/nix-build-octave-10.3.0-video-2.1.3.drv-0/source/src /private/tmp/nix-build-octave-10.3.0-video-2.1.3.drv-0/source
patching script interpreter paths in bootstrap configure
find: 'configure': No such file or directory
bootstrap: interpreter directive changed from "#!/bin/bash" to "/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash"
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking for mkoctfile... yes
checking pkg-config is at least version 0.9.0... yes
checking for libswscale, libavformat, libavcodec, libavutil... yes
configure: creating ./config.status
config.status: creating Makefile
configure:

Octave-Forge video package is now configured with

   FFMPEG LIBS:       -L/nix/store/idaw5gj2m1jdi92kdvwd5ip7f4vx6gjl-ffmpeg-7.1.2-lib/lib -lswscale -lavformat -lavcodec -lavutil
   FFMPEG CFLAGS:     -I/nix/store/wmgnrpkdq68296n2piya3xvmyq09qayy-ffmpeg-7.1.2-dev/include
   DEFS:              -DPACKAGE_NAME=\"Octave-Forge\ video\ package\" -DPACKAGE_TARNAME=\"octave-forge-video-package\" -DPACKAGE_VERSION=\"2.1.1\" -DPACKAGE_STRING=\"Octave-Forge\ video\ package\ 2.1.1\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\"

/private/tmp/nix-build-octave-10.3.0-video-2.1.3.drv-0/source
In file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
/nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:236:24: warning: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations]
  236 |   std::unique_ptr<std::wbuffer_convert<convfacet_u8, char>> m_converter;
      |                        ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: note: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here
 3356 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : public basic_streambuf<_Elem, _Tr> {
      |                            ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  696 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
In file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
/nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:148:34: warning: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations]
  148 |           = std::unique_ptr<std::wbuffer_convert<convfacet_u8, char>>
      |                                  ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: note: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here
 3356 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : public basic_streambuf<_Elem, _Tr> {
      |                            ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  696 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
In file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
/nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:149:23: warning: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations]
  149 |             (new std::wbuffer_convert<convfacet_u8, char>
      |                       ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: note: 'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here
 3356 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : public basic_streambuf<_Elem, _Tr> {
      |                            ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  696 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
3 warnings generated.
buildPhase completed in 37 seconds
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-octave-10.3.0-video-2.1.3.drv-0/ in /nix/store/lnn24gggmwkc2i39ggmdz5pb4mizsf53-octave-10.3.0-video-2.1.3...
patching script interpreter paths in /nix/store/lnn24gggmwkc2i39ggmdz5pb4mizsf53-octave-10.3.0-video-2.1.3
Running phase: writeRequiredOctavePackagesPhase
Executing writeRequiredOctavePackagesPhase
building '/nix/store/9yllch1f8zc51dyqr6g81g2x9dvciah0-octave-10.3.0-env.drv'...
created 6 symlinks in user environment
warning: doc_cache_create: unusable help text found in file 'demo_low_level_write_frame'
warning: called from
    doc_cache_create>handle_function at line 98 column 5
    doc_cache_create>create_cache at line 118 column 6
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 3
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: doc_cache_create: unusable help text found in file 'test_roundtrip'
warning: called from
    doc_cache_create>handle_function at line 98 column 5
    doc_cache_create>create_cache at line 118 column 6
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 3
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

For information about changes from previous versions of the video package, run 'news video'.
Please report any issues with the video package at "https://gnu-octave.github.io/packages/video/"
error: ignoring const execution_exception& while preparing to exit
program_PATH to change to is: /nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin:/nix/store/xly271kclpwmw3z6p2bpjx9x441k5yii-octave-10.3.0/bin
Recurse to propagated-build-input: /nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env
Recurse to propagated-build-input: /nix/store/lnn24gggmwkc2i39ggmdz5pb4mizsf53-octave-10.3.0-video-2.1.3
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave-10.3.0'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave-cli'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/mkoctfile'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave-cli-10.3.0'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave-config'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/mkoctfile-10.3.0'...
wrapping `/nix/store/kz5ngr1417s56g8v7hlih54di5mx9cdp-octave-10.3.0-env/bin/octave-config-10.3.0'...
Testing functions in package 'video':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ...0-env/share/octave/octave_packages/video-2.1.3/VideoReader.m  pass    1/1    [ 0.007s /  0.007s]
  ...0-env/share/octave/octave_packages/video-2.1.3/VideoWriter.m INFO: median(relative error) = 0.00%
INFO: size = 14408.6 kB
[swscaler @ 0xb8d5f8000] No accelerated colorspace conversion found from yuv420p to bgr24.
INFO: median(relative error) = 0.75%
INFO: size = 73.849 kB
[swscaler @ 0xb8d56c000] No accelerated colorspace conversion found from yuv420p to bgr24.
INFO: median(relative error) = 0.70%
INFO: size = 12.456 kB
[swscaler @ 0xb8d758000] No accelerated colorspace conversion found from yuv420p to bgr24.
INFO: median(relative error) = 0.78%
INFO: size = 11.752 kB
[swscaler @ 0xb8d7ac000] No accelerated colorspace conversion found from yuv420p to bgr24.
INFO: median(relative error) = 0.78%
INFO: size = 11.711 kB
ERROR: Can't guess output format from filename '/tmp/comma_not_dot,mp4' (cap_ffmpeg_impl_ov.hpp:2175)
 pass    6/6    [ 1.533s /  1.421s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   1.6s /    1.5s]
Summary:

  PASS                                7
  FAIL                                0

See the file /Users/nick/dev/misc/fntests.log for additional details.

3 (of 5) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /Users/nick/dev/misc/fntests.log).
```
