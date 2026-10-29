From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: modernize a bit
Date: Thu, 29 Oct 2026 01:49:00 +0000
Message-ID: <576765.c6485637692@nixpkgs.nixlore.dev>
In-Reply-To: <576765@nixpkgs.nixlore.dev>
References: <576765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576765#issuecomment-6485637692
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

youtrack is broken in main when attempting to get the tar/blob: /nix/store/k79j0gg30dnw10m4k5fyzpvv2c6h36hk-docker-image-jetbrains-youtrack-latest.tar.drv

qemu_full is currently broken in the main branch due to ceph, same failure in this branch:

```
fabian@fabian-desktop ~/D/O/n/main (master)> nix build .#qemu_full
error: Cannot build '/nix/store/pgd56qqj95nq8ffyailwqd01g4891qjv-ceph-20.2.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/6hynbrppqqcf2i315ainzhzxc1b5791w-ceph-20.2.4-client
         /nix/store/b62dw4hj8bxx2lfsh83hmnyj9dabi494-ceph-20.2.4-dev
         /nix/store/cjlkgs29qacm8277awxs6d35ykmmnhiz-ceph-20.2.4
         /nix/store/fghvy4pnwcf2gl9g2j5njhrsah3dd6a9-ceph-20.2.4-lib
         /nix/store/lf2ry93bhyx8pyrck4mp8s5485kg1yvk-ceph-20.2.4-doc
         /nix/store/vfp9yaq9bddknnscl90hfw0ga6z4gwy5-ceph-20.2.4-man
       Last 25 log lines:
       > [  5%] Built target ceph_zstd
       > [  5%] Built target common_buffer_obj
       > [  5%] Linking CXX static library ../../lib/libfmt.a
       > [  5%] Built target fmt
       > [  5%] Built target jerasure_objs
       > [  5%] Linking CXX shared library ../../../lib/libceph_crypto_openssl.so
       > [  5%] Built target ceph_crypto_openssl
       > [  5%] Linking CXX static library ../../lib/liberasure_code.a
       > [  5%] Built target erasure_code
       > [  5%] Linking CXX static library ../../lib/libextblkdev.a
       > [  5%] Built target extblkdev
       > [  5%] Built target erasure_code_objs
       > -- isal_crypto_ext build command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/crypto/isa-l/isal_crypto_ext-prefix/src/isal_crypto_ext-stamp/isal_crypto_ext-build-*.log
       > [  5%] No install step for 'isal_crypto_ext'
       > [  5%] Completed 'isal_crypto_ext'
       > [  5%] Built target isal_crypto_ext
       > -- isal_ext configure command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-configure-*.log
       > [  5%] Performing build step for 'isal_ext'
       > -- isal_ext build command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-build-*.log
       > [  5%] Performing install step for 'isal_ext'
       > -- isal_ext install command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-install-*.log
       > [  5%] Completed 'isal_ext'
       > [  5%] Built target isal_ext
       > [  7%] Built target common-options-objs
       > make: *** [Makefile:146: all] Error 2
       For full logs, run:
         nix log /nix/store/pgd56qqj95nq8ffyailwqd01g4891qjv-ceph-20.2.4.drv
error: Cannot build '/nix/store/j3irqd29zba0g05svzgwc8d3vks0ls7i-qemu-11.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4724da60mvppfy6fwcv0vi8zj1lzn247-qemu-11.1.2-debug
         /nix/store/6m5rw7jrbnqbgrvybx2dka5i3jg16h0d-qemu-11.1.2-ga
         /nix/store/6rbj1q2s98g332jzsjc07j9irayq9jh6-qemu-11.1.2-doc
         /nix/store/l3r2h91ljs2wbwp5fwj32yvb16mdn5gf-qemu-11.1.2
```
