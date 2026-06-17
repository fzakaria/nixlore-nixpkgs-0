From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.libultrahdr`
Date: Wed, 17 Jun 2026 11:15:29 +0000
Message-ID: <532626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532626
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs#legacyPackages.i686-linux.libultrahdr`

[2x0ln4bnpbsdxwcf7jp8p37k7688zwb2-libultrahdr-1.4.0.txt](https://github.com/user-attachments/files/29044419/2x0ln4bnpbsdxwcf7jp8p37k7688zwb2-libultrahdr-1.4.0.txt)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[24/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/jpeg/jpeg_segment_builder.cc.o
[25/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/jpeg/jpeg_xmp_info_builder.cc.o
[26/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/utils/file_utils.cc.o
[27/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_attribute_rule.cc.o
[28/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_cdata_and_comment_rules.cc.o
[29/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_handler.cc.o
[30/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_element_rules.cc.o
[31/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/modp_b64/modp_b64.cc.o
[32/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_pi_rule.cc.o
[33/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_token_context.cc.o
[34/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_writer.cc.o
[35/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_reader.cc.o
[36/61] Building CXX object CMakeFiles/image_io.dir/third_party/image_io/src/xml/xml_rule.cc.o
[37/61] Building CXX object CMakeFiles/core.dir/lib/src/gainmapmetadata.cpp.o
[38/61] Building CXX object CMakeFiles/core.dir/lib/src/editorhelper.cpp.o
[39/61] Linking CXX static library libimage_io.a
[40/61] Building CXX object CMakeFiles/core.dir/lib/src/jpegdecoderhelper.cpp.o
[41/61] Building CXX object CMakeFiles/core.dir/lib/src/gainmapmath.cpp.o
[42/61] Building CXX object CMakeFiles/core.dir/lib/src/jpegencoderhelper.cpp.o
[43/61] Building CXX object CMakeFiles/core.dir/lib/src/multipictureformat.cpp.o
[44/61] Building CXX object CMakeFiles/core.dir/lib/src/icc.cpp.o
[45/61] Building CXX object CMakeFiles/core.dir/lib/src/jpegrutils.cpp.o
[46/61] Building CXX object CMakeFiles/core.dir/lib/src/jpegr.cpp.o
[47/61] Building CXX object CMakeFiles/ultrahdr_app.dir/examples/ultrahdr_app.cpp.o
[48/61] Building CXX object CMakeFiles/core.dir/lib/src/ultrahdr_api.cpp.o
[49/61] Linking CXX static library libcore.a
[50/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/gainmapmetadata_test.cpp.o
[51/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/icchelper_test.cpp.o
[52/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/jpegencoderhelper_test.cpp.o
[53/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/editorhelper_test.cpp.o
[54/61] Linking CXX shared library libuhdr.so.1.4.0
[55/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/jpegdecoderhelper_test.cpp.o
[56/61] Creating library symlink libuhdr.so.1 libuhdr.so
[57/61] Linking CXX static library libuhdr.a
[58/61] Linking CXX executable ultrahdr_app
FAILED: [code=1] ultrahdr_app 
: && /nix/store/dx6cb2nbh1kh0d6f1mv27l7q4lk1jgbd-gcc-wrapper-15.2.0/bin/g++ -O3 -DNDEBUG -Wl,--dependency-file=CMakeFiles/ultrahdr_app.dir/link.d CMakeFiles/ultrahdr_app.dir/examples/ultrahdr_app.cpp.o -o ultrahdr_app  libcore.a  /nix/store/0939gbbzka8lnh715273mdvbf5gkk3r7-libjpeg-turbo-3.1.4/lib/libjpeg.so  libimage_io.a && :
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: libcore.a(ultrahdr_api.cpp.o): in function `std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()':
ultrahdr_api.cpp:(.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv[_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv]+0x54): undefined reference to `__atomic_fetch_add_4'
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: ultrahdr_api.cpp:(.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv[_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv]+0xc0): undefined reference to `__atomic_fetch_add_4'
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: libcore.a(ultrahdr_api.cpp.o): in function `photos_editing_formats::image_io::JpegScanner::~JpegScanner()':
ultrahdr_api.cpp:(.text._ZN22photos_editing_formats8image_io11JpegScannerD2Ev[_ZN22photos_editing_formats8image_io11JpegScannerD5Ev]+0x84): undefined reference to `__atomic_fetch_add_4'
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: ultrahdr_api.cpp:(.text._ZN22photos_editing_formats8image_io11JpegScannerD2Ev[_ZN22photos_editing_formats8image_io11JpegScannerD5Ev]+0x100): undefined reference to `__atomic_fetch_add_4'
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: ultrahdr_api.cpp:(.text._ZN22photos_editing_formats8image_io11JpegScannerD2Ev[_ZN22photos_editing_formats8image_io11JpegScannerD5Ev]+0x170): undefined reference to `__atomic_fetch_add_4'
/nix/store/kyan9443h0f7l22zmdk3gj2lm4pwyr5a-binutils-2.46/bin/ld.bfd: libcore.a(ultrahdr_api.cpp.o):ultrahdr_api.cpp:(.text._ZN22photos_editing_formats8image_io11JpegScannerD2Ev[_ZN22photos_editing_formats8image_io11JpegScannerD5Ev]+0x194): more undefined references to `__atomic_fetch_add_4' follow
collect2: error: ld returned 1 exit status
[59/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/gainmapmath_test.cpp.o
[60/61] Building CXX object CMakeFiles/ultrahdr_unit_test.dir/tests/jpegr_test.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

https://github.com/google/libultrahdr/pull/376
https://github.com/google/libultrahdr/pull/383

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@yzx9

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532626
