From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuv: fails to build on aarch64-darwin
Date: Fri, 05 Sep 2025 07:15:00 +0000
Message-ID: <440343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440343
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Unable to build libuv-1.51.0 on arm64 macOS.

```text
...
libuv> ======================================================
libuv> 1 of 1 test failed
libuv> Please report to https://github.com/libuv/libuv/issues
libuv> ======================================================
libuv> make[1]: *** [Makefile:5745: check-TESTS] Error 1
libuv> make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.51.0.drv-0/source'
libuv> make: *** [Makefile:6017: check-am] Error 2
error: builder for '/nix/store/ri26ch2mnmjkyir8xywv4gcrqfahy7gk-libuv-1.51.0.drv' failed with exit code 2;
       last 25 log lines:
       > ok 341 - udp_send_and_recv
       > ok 342 - udp_send_immediate
       > ok 343 - udp_send_unix
       > ok 344 - udp_send_unreachable
       > ok 345 - udp_sendmmsg_error
       > ok 346 - udp_try_send
       > ok 347 - uname
       > ok 348 - unref_in_prepare_cb
       > ok 349 - utf8_decode1
       > ok 350 - utf8_decode1_overrun
       > ok 351 - walk_handles
       > ok 352 - watcher_cross_stop
       > ok 353 - we_get_signal
       > ok 354 - we_get_signal_one_shot
       > ok 355 - we_get_signals
       > ok 356 - we_get_signals_mixed
       > ok 357 - wtf8
       > FAIL: test/run-tests
       > ======================================================
       > 1 of 1 test failed
       > Please report to https://github.com/libuv/libuv/issues
       > ======================================================
       > make[1]: *** [Makefile:5745: check-TESTS] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.51.0.drv-0/source'
       > make: *** [Makefile:6017: check-am] Error 2
       For full logs, run:
         nix log /nix/store/ri26ch2mnmjkyir8xywv4gcrqfahy7gk-libuv-1.51.0.drv
error (ignored): error: cannot unlink "/private/tmp/nix-build-libarchive-3.8.1.drv-15/source": Directory not empty
error: 1 dependencies of derivation '/nix/store/156czv0dh38br5b0sl7rlas77kanx7i9-cmake-3.31.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/620f7jl65qfp5iyidvrcwwm97200aif1-nodejs-22.18.0-source.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qsw2vwsvd258ih2wnf2bbczk4ig8ngrj-nodejs-22.18.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mal9y5dj8da5n91jfprpphg6agksgpd3-python3.13-gevent-25.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cvc0xa3n2mvz5akzhmbr3fnlpbdkhsgw-aften-0.0.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d7ryh8w3izjfr4fx4zvzz28242ykrwgj-brotli-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wgqnqammrj5m5wy0dpsc80mwf8800lk-cargo-1.89.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k5ks2idgs4hkbbyiqvs4xlb8v47p3vym-cargo-1.89.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0plm259zv9329fhlql6ig4dsf4yhjazp-catch-1.12.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/prs341cijzr0fz6fqfrdrq7rysns08wq-cjson-1.7.18.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ch99rbbvmgf0bghxbjjs140l9fcpwjv8-flac-1.5.0.drv' failed to build
error (ignored): error: cannot unlink "/private/tmp/nix-build-guile-2.2.7.drv-7/guile-2.2.7": Directory not empty
error: 1 dependencies of derivation '/nix/store/fdqxav4x895mrxz1wy74d9jddaaiq73i-fontforge-20230101.drv' failed to build
error: 1 dependencies of derivation '/nix/store/850g6gda0h740ibh2w20ifl8bwa1cgaq-graphite2-1.3.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kksqmp626ccla6s2vxxc2qzba9y2p26i-libaom-3.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/di9l48c5yg363lcc29q1c9b8s5vs8nhg-libavif-1.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r5h120h1v54iv3s7x2k25cwa0jjdz9aw-libjpeg-turbo-3.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/41vnw1zj8amz54carfh8b1gigz4jf59z-liblapack-3.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4bvd3sw812cq5y2cfcdl7l404rxnsbms-libogg-1.3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9i779j8r8pmid4cr6bvc210s8js39h4w-libtiff-4.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mi0zfrj2nwjvh7cr9q27ysjmjzjgzyfc-libwebp-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ip7s8j8nfmd41169czbzcm955jgzib2w-opencl-headers-2025.07.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21ik25442ms1np0l1vdzb650ig34l0wx-openmp-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p2194y42smh86mq982d1fij85nvia8qv-prettier-3.6.2.drv' failed to build
error (ignored): error: cannot unlink "/private/tmp/nix-build-gfortran-14.3.0.drv-14/gcc-14.3.0/gcc/testsuite": Directory not empty
error: 1 dependencies of derivation '/nix/store/n0l1jyyfw00ayicwb0qn8nbybxpfahqw-python3.13-execnet-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ksq3qfkhbkgqd43g2qhrdp3slf3b6r5b-qhull-2020.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ipdkly2j80fjlg7a1x847pxnw93ivr5y-rustc-1.89.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fz7jzc4sg4n698sai414r0p0s9xqb92p-xxHash-0.8.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nck3ng25glhdzgjdls8xc4z349j8k201-zlib-ng-2.2.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kffj0a8ywn005spg5h0134nfzr9qp55c-zopfli-1.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kbxsnfr1mjip0a3cfp1viag0wcrndwpb-git-2.50.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/995fzll107nalpm15jsmmcsyalp3yci5-ruby-3.3.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4h7168ljmpp772f43rwbinicry0mdk51-treefmt.toml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/642agg3w21vzkr51w2lcdp4m0q2a6xkf-treefmt-check.drv' failed to build
```

### Steps to reproduce

`nix flake check --print-build-logs`

### Expected behaviour

Build should be successful.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pwfxpgb0dcy9fzpa4srjvich4gn3drfx-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440343
