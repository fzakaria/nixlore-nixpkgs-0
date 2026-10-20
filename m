From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Tue, 20 Oct 2026 13:52:56 +0000
Message-ID: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- update flake
- try to build samba

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349421360

### Relevant log output

```console
[  3%] Building CXX object src/extblkdev/vdo/CMakeFiles/ceph_ebd_vdo.dir/ExtBlkDevVdo.cc.o
CMake Error at /build/ceph-20.2.4.tar.gz-patched/build/qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure-Release.cmake:37 (message):
  Command failed: 1

   '/nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/bin/cmake' '-Dmake=' '-Dconfig=' '-P' '/build/ceph-20.2.4.tar.gz-patched/build/qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure-Release-impl.cmake'

  See also

    /build/ceph-20.2.4.tar.gz-patched/build/qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure.log


-- Log output is:
CMake Error at /build/ceph-20.2.4.tar.gz-patched/build/qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure-Release-impl.cmake:9 (message):
  Command failed (exec format error):

   './autogen.sh'



CMake Error at /build/ceph-20.2.4.tar.gz-patched/build/qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure-Release.cmake:47 (message):
  Stopping after outputting logs.


make[2]: *** [CMakeFiles/qatlib_ext.dir/build.make:92: qatlib_ext-prefix/src/qatlib_ext-stamp/qatlib_ext-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:2666: CMakeFiles/qatlib_ext.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Building CXX object src/cls/CMakeFiles/cls_lock_client.dir/lock/cls_lock_ops.cc.o
[  3%] Performing build step for 'isal_crypto_ext'
[  3%] Building C object src/erasure-code/jerasure/CMakeFiles/jerasure_objs.dir/jerasure/src/jerasure.c.o
[  4%] Building C object src/erasure-code/jerasure/CMakeFiles/gf-complete_objs.dir/gf-complete/src/gf_w16.c.o
...
[  7%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/rbd_options.cc.o
[  7%] Building C object src/erasure-code/jerasure/CMakeFiles/gf-complete_objs.dir/gf-complete/src/gf_w4.c.o
[  7%] Linking CXX static library ../../lib/libcpu_profiler.a
In static member function 'static void ceph::buffer::v15_2_0::raw_combined::operator delete(void*)',
    inlined from 'virtual ceph::buffer::v15_2_0::raw_zeros::~raw_zeros()' at /build/ceph-20.2.4.tar.gz-patched/src/common/buffer.cc:157:5:
/build/ceph-20.2.4.tar.gz-patched/src/common/buffer.cc:136:33: warning: '*(ceph::buffer::v15_2_0::raw_combined*)this.ceph::buffer::v15_2_0::raw_combined::ceph::buffer::v15_2_0::raw.ceph::buffer::v15_2_0::raw::data' may be used uninitialized [-Wmaybe-uninitialized]
  136 |       aligned_free((void *)raw->data);
      |                            ~~~~~^~~~
[  7%] Built target cpu_profiler
[  7%] Building C object src/erasure-code/jerasure/CMakeFiles/gf-complete_objs.dir/gf-complete/src/gf_rand.c.o
[  7%] Building C object src/erasure-code/jerasure/CMakeFiles/gf-complete_objs.dir/gf-complete/src/gf_w8.c.o
[  7%] Linking CXX shared library ../../lib/libcls_numops.so
[  7%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/rbd-mirror_options.cc.o
[  7%] Linking CXX shared library ../../../lib/libceph_zstd.so
[  7%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/immutable-object-cache_options.cc.o
[  7%] Linking CXX static library ../../lib/libheap_profiler.a
[  7%] Built target heap_profiler
[  7%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/ceph-exporter_options.cc.o
[  7%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/rgw_options.cc.o
In function 'gf_w8_table_init',
    inlined from 'gf_w8_init' at /build/ceph-20.2.4.tar.gz-patched/src/erasure-code/jerasure/gf-complete/src/gf_w8.c:2321:36:
/build/ceph-20.2.4.tar.gz-patched/src/erasure-code/jerasure/gf-complete/src/gf_w8.c:1176:7: warning: 'scase' may be used uninitialized [-Wmaybe-uninitialized]
 1176 |       switch (scase) {
      |       ^~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/erasure-code/jerasure/gf-complete/src/gf_w8.c: In function 'gf_w8_init':
/build/ceph-20.2.4.tar.gz-patched/src/erasure-code/jerasure/gf-complete/src/gf_w8.c:1140:22: note: 'scase' was declared here
 1140 |   int a, b, c, prod, scase;
      |                      ^~~~~
[  7%] Built target gf-complete_objs
[  7%] Built target cls_numops
[  7%] Built target ceph_zstd
[  7%] Linking CXX static library ../../lib/libcls_lock_client.a
[  7%] Built target cls_lock_client
[  7%] Linking CXX static library ../../lib/libfmt.a
[  7%] Built target fmt
[  7%] Built target common_buffer_obj
[  7%] Built target jerasure_objs
[  7%] Linking CXX shared library ../../../lib/libceph_crypto_openssl.so
[  7%] Built target ceph_crypto_openssl
[  7%] Linking CXX static library ../../lib/libextblkdev.a
[  7%] Built target extblkdev
[  7%] Linking CXX static library ../../lib/liberasure_code.a
[  7%] Built target erasure_code
[  7%] Built target erasure_code_objs
[  7%] Linking CXX shared library ../../../lib/libceph_ebd_fcm.so
[  7%] Linking CXX shared library ../../lib/libcls_hello.so
[  7%] Built target ceph_ebd_fcm
[  7%] Linking CXX shared library ../../../lib/libceph_ebd_vdo.so
[  7%] Built target cls_hello
[  7%] Built target ceph_ebd_vdo
-- isal_crypto_ext build command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/crypto/isa-l/isal_crypto_ext-prefix/src/isal_crypto_ext-stamp/isal_crypto_ext-build-*.log
[  7%] No install step for 'isal_crypto_ext'
[  7%] Completed 'isal_crypto_ext'
[  7%] Built target isal_crypto_ext
-- isal_ext configure command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-configure-*.log
[  7%] Performing build step for 'isal_ext'
-- isal_ext build command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-build-*.log
[  7%] Performing install step for 'isal_ext'
-- isal_ext install command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-install-*.log
[  7%] Completed 'isal_ext'
[  7%] Built target isal_ext
[  9%] Built target common-options-objs
make: *** [Makefile:146: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576414
