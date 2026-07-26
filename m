From: "Sm00shed" <Sm00shed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: angle: internal libs exported in pkg-config Libs:
Date: Sun, 26 Jul 2026 17:35:36 +0000
Message-ID: <546015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546015
X-GitHub-Login: Sm00shed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

angle.pc lists internal libs in Libs::
- EGL_vulkan_secondaries
- GLESv2_vulkan_secondaries
- GLESv2_with_capture
- VkICD_mock_icd

pkg-config --libs angle returns all of them. On Linux this goes unnoticed, on macOS it causes ObjC class duplication warnings.

### Steps to reproduce

1. Install angle via nixpkgs
2. Run: pkg-config --libs angle
3. Note internal libs in output

### Expected behaviour

Only public libs in Libs:

### Screenshots

_No response_

### Relevant log output

```console
objc[2569]: Class ANGLESwapCGLLayer is implemented in both libGLESv2.dylib and libGLESv2_vulkan_secondaries.dylib. Spurious casting failures and mysterious crashes.
```

### Additional context

Note: drafted with assistance of Claude, reviewed and verified by me.

Workaround: strip internal libs in postFixup.

### System metadata

valuation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
these 61 paths will be fetched (264.2 MiB download, 1.3 GiB unpacked):
  /nix/store/cawzx0h9xc8pzz7akxc92kgwxfc8pacn-Csu-88
  /nix/store/v65d3766jzb0qpvh11dgkvwmxjj5dh7y-DarwinTools-1
  /nix/store/f2ng1y7ar7x1iv4k9gj6lkakr68c3iid-apple-sdk-14.4
  /nix/store/93lxfa3hg9944zd0wsb2pvy20l9p0z1n-bash-interactive-5.3p9
  /nix/store/rnshaqbhspdi704g5n3clrkk31rpxh7v-bzip2-1.0.8
  /nix/store/z69a0nic91419hlg5m9amab0bcqwahlv-bzip2-1.0.8-bin
  /nix/store/0zg6yqjrgvcjczl22m8qxv4sla692l6k-cctools-1010.6
  /nix/store/rgx7gx91b5yy1phsk0qvzl3bf1l1mw4x-cctools-1010.6-libtool
  /nix/store/waa07y3kxzy5wvn5xs5ylib1w0w2f92s-cctools-binutils-darwin-1010.6
  /nix/store/chsf1423kjal32x9jqnf2y9ydh8i3z5x-cctools-binutils-darwin-wrapper-1010.6
  /nix/store/wdjk9g74gr5rprmdvx9g5s84c9sbn4n0-clang-21.1.8
  /nix/store/jvff3i7xif88i0rsj1pfm6y6k2qnn915-clang-21.1.8-lib
  /nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8
  /nix/store/wkygr1a8khvj7x2shzyvbdfm76iyy9q0-compiler-rt-libc-21.1.8
  /nix/store/p7jzyfiyl5gycswvyp7bm64yms2qs1wv-compiler-rt-libc-21.1.8-dev
  /nix/store/5m3k4f22kg542p2lr4ikk2xj6grlmvrg-coreutils-9.11
  /nix/store/sp9pgqzhbwfdpgmn1skq1rxcv1xcflhs-cups-headers-2.4.19
  /nix/store/i8ix8mqzcllzigx9dy046axn3g0w08cp-diffutils-3.12
  /nix/store/llkxnw0038jx8i2c01grq75jk32vs54b-ed-1.22.5
  /nix/store/w3brgpzmza9iz0fh2q3hycmw11ig0klh-expand-response-params
  /nix/store/lnxqsqi2shcq5pidbbadljna7haasy55-file-5.47
  /nix/store/ix0a9p3m012l4d59w3g1lfsdx2azdn08-findutils-4.10.0
  /nix/store/nrjma0cjf0w66v99chkyayr3lh70q9yp-gawk-5.4.0
  /nix/store/f46icmrv0rpaykfxs313d4g17g0jxn02-gettext-1.0
  /nix/store/4qry7dy7zhrfcswmip1y1vj7gd0jiqd6-gmp-with-cxx-6.3.0
  /nix/store/b64rpqqkc7c53vd77g48g9hs0hy889s2-gnugrep-3.12
  /nix/store/60y2hs45l18g56ykw9789b5vhhi2ls5q-gnumake-4.4.1
  /nix/store/cvkh602mhz8jyq4hnajkkm22xbyc3ndg-gnused-4.9
  /nix/store/9z132234zlrg0fgmsychpi86a762mmwi-gnutar-1.35
  /nix/store/cg0dga307n1m8m1hg7hkys3fw2hlxb7d-gzip-1.14
  /nix/store/p6xirwm9xgmwbsxr2xzyxzlyfbcyq7ry-ld64-956.6
  /nix/store/xshhma8rl3zx1b7v31g85x82qnfa2m6w-ld64-956.6-lib
  /nix/store/5xn9pq7m5wkjgr7ml9n6pyw8jrh7g57g-libSystem-B
  /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4
  /nix/store/7vqiqcnylavl3g3p8xlpvcfhmgz753bx-libffi-40
  /nix/store/jk7dsfjs2i6d1jgchzxlv8083dhl20rh-libiconv-113
  /nix/store/83s6182rp2zxm4zr673g9i6vqahcfq5d-libiconv-113-dev
  /nix/store/pspb88jhff838h6dadfr5415cavazc3m-libresolv-93
  /nix/store/z3r98nasi4y281ib58z9vn1hinvqvd5p-libresolv-93-dev
  /nix/store/hz8fj3ghpwifpwb3qif5bwqcilynh7vw-libsbuf-14.1.0
  /nix/store/98p6lqip58rj2j4knyfd8vli7y2ngp0d-libsbuf-14.1.0-dev
  /nix/store/r95vfr4pv5aik7i0x3wxknki4xg6npkm-libutil-73
  /nix/store/kgas62y4b2nv1d8jhl8bfinprafr1gba-libxml2-2.15.2
  /nix/store/icjli6hy7h1n3zb7yzi8z79cx6c5dvzk-llvm-21.1.8
  /nix/store/pmdrxkdj92bnfg6hymw3lkjqq9430sx3-llvm-21.1.8-lib
  /nix/store/c8192cskpg395cdnbci51h2hy3wpys8w-locale-118
  /nix/store/7z5hlysrvd7vk9laiggmy9dj7y25c8jc-ncurses-6.6
  /nix/store/zdy3vd6kp954f8q3q2irr1d9ln47gcx9-ncurses-6.6-dev
  /nix/store/4vmdayh42psfkm2myi0ydyppiyrp6lkb-ncurses-6.6-man
  /nix/store/s2l282g7l9xjxy1d91h86qvh0qgg3nyk-nix-info
  /nix/store/ly6s18plvybyggy2m862bkdg3ghghx2j-openssl-3.6.2
  /nix/store/yszdzr1861qv9n59vckz2qlwnxlskmz0-patch-2.8
  /nix/store/h2vbdjr4iba8v7rhgwaaffbxcwhap5ws-pcre2-10.46
  /nix/store/a4y8ba9j0zczx43ba5ai0dc89fpvikhp-readline-8.3p3
  /nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin
  /nix/store/ks94ls7mbxgxcp82d22cvq5djylvs2x7-xar-minimal-501-lib
  /nix/store/yxc1d9kp8dpjjl74n33z2rm81g3f3sl5-xcbuild-0.1.1-unstable-2019-11-20
  /nix/store/q5f2mi5lz6xdgf96j0l3n6skknwj6mif-xcbuild-0.1.1-unstable-2019-11-20-xcrun
  /nix/store/5q0ffs0kdcf4i5hlvsalxhd6w3ivqbd8-xz-5.8.3
  /nix/store/pf9pkwlnw5dwws8ndy9z5adxjai9wrrb-xz-5.8.3-bin
  /nix/store/l1ws496f5l50nn76m3m2hwshab91xhz2-zlib-1.3.2
copying path '/nix/store/v65d3766jzb0qpvh11dgkvwmxjj5dh7y-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/nrjma0cjf0w66v99chkyayr3lh70q9yp-gawk-5.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/60y2hs45l18g56ykw9789b5vhhi2ls5q-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cvkh602mhz8jyq4hnajkkm22xbyc3ndg-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/jk7dsfjs2i6d1jgchzxlv8083dhl20rh-libiconv-113' from 'https://cache.nixos.org'...
copying path '/nix/store/c8192cskpg395cdnbci51h2hy3wpys8w-locale-118' from 'https://cache.nixos.org'...
copying path '/nix/store/7z5hlysrvd7vk9laiggmy9dj7y25c8jc-ncurses-6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/cawzx0h9xc8pzz7akxc92kgwxfc8pacn-Csu-88' from 'https://cache.nixos.org'...
copying path '/nix/store/rnshaqbhspdi704g5n3clrkk31rpxh7v-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/wkygr1a8khvj7x2shzyvbdfm76iyy9q0-compiler-rt-libc-21.1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/sp9pgqzhbwfdpgmn1skq1rxcv1xcflhs-cups-headers-2.4.19' from 'https://cache.nixos.org'...
copying path '/nix/store/4qry7dy7zhrfcswmip1y1vj7gd0jiqd6-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w3brgpzmza9iz0fh2q3hycmw11ig0klh-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/5xn9pq7m5wkjgr7ml9n6pyw8jrh7g57g-libSystem-B' from 'https://cache.nixos.org'...
copying path '/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4' from 'https://cache.nixos.org'...
copying path '/nix/store/r95vfr4pv5aik7i0x3wxknki4xg6npkm-libutil-73' from 'https://cache.nixos.org'...
copying path '/nix/store/llkxnw0038jx8i2c01grq75jk32vs54b-ed-1.22.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cg0dga307n1m8m1hg7hkys3fw2hlxb7d-gzip-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/7vqiqcnylavl3g3p8xlpvcfhmgz753bx-libffi-40' from 'https://cache.nixos.org'...
copying path '/nix/store/pspb88jhff838h6dadfr5415cavazc3m-libresolv-93' from 'https://cache.nixos.org'...
copying path '/nix/store/hz8fj3ghpwifpwb3qif5bwqcilynh7vw-libsbuf-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4vmdayh42psfkm2myi0ydyppiyrp6lkb-ncurses-6.6-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ly6s18plvybyggy2m862bkdg3ghghx2j-openssl-3.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h2vbdjr4iba8v7rhgwaaffbxcwhap5ws-pcre2-10.46' from 'https://cache.nixos.org'...
copying path '/nix/store/98p6lqip58rj2j4knyfd8vli7y2ngp0d-libsbuf-14.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z69a0nic91419hlg5m9amab0bcqwahlv-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5q0ffs0kdcf4i5hlvsalxhd6w3ivqbd8-xz-5.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/l1ws496f5l50nn76m3m2hwshab91xhz2-zlib-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yszdzr1861qv9n59vckz2qlwnxlskmz0-patch-2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/z3r98nasi4y281ib58z9vn1hinvqvd5p-libresolv-93-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lnxqsqi2shcq5pidbbadljna7haasy55-file-5.47' from 'https://cache.nixos.org'...
copying path '/nix/store/pf9pkwlnw5dwws8ndy9z5adxjai9wrrb-xz-5.8.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5m3k4f22kg542p2lr4ikk2xj6grlmvrg-coreutils-9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/zdy3vd6kp954f8q3q2irr1d9ln47gcx9-ncurses-6.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a4y8ba9j0zczx43ba5ai0dc89fpvikhp-readline-8.3p3' from 'https://cache.nixos.org'...
copying path '/nix/store/b64rpqqkc7c53vd77g48g9hs0hy889s2-gnugrep-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/i8ix8mqzcllzigx9dy046axn3g0w08cp-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/ix0a9p3m012l4d59w3g1lfsdx2azdn08-findutils-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p7jzyfiyl5gycswvyp7bm64yms2qs1wv-compiler-rt-libc-21.1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/93lxfa3hg9944zd0wsb2pvy20l9p0z1n-bash-interactive-5.3p9' from 'https://cache.nixos.org'...
copying path '/nix/store/f46icmrv0rpaykfxs313d4g17g0jxn02-gettext-1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/83s6182rp2zxm4zr673g9i6vqahcfq5d-libiconv-113-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kgas62y4b2nv1d8jhl8bfinprafr1gba-libxml2-2.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pmdrxkdj92bnfg6hymw3lkjqq9430sx3-llvm-21.1.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yxc1d9kp8dpjjl74n33z2rm81g3f3sl5-xcbuild-0.1.1-unstable-2019-11-20' from 'https://cache.nixos.org'...
copying path '/nix/store/xshhma8rl3zx1b7v31g85x82qnfa2m6w-ld64-956.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ks94ls7mbxgxcp82d22cvq5djylvs2x7-xar-minimal-501-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/q5f2mi5lz6xdgf96j0l3n6skknwj6mif-xcbuild-0.1.1-unstable-2019-11-20-xcrun' from 'https://cache.nixos.org'...
copying path '/nix/store/s2l282g7l9xjxy1d91h86qvh0qgg3nyk-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/9z132234zlrg0fgmsychpi86a762mmwi-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/jvff3i7xif88i0rsj1pfm6y6k2qnn915-clang-21.1.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/p6xirwm9xgmwbsxr2xzyxzlyfbcyq7ry-ld64-956.6' from 'https://cache.nixos.org'...
copying path '/nix/store/icjli6hy7h1n3zb7yzi8z79cx6c5dvzk-llvm-21.1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rgx7gx91b5yy1phsk0qvzl3bf1l1mw4x-cctools-1010.6-libtool' from 'https://cache.nixos.org'...
copying path '/nix/store/0zg6yqjrgvcjczl22m8qxv4sla692l6k-cctools-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wdjk9g74gr5rprmdvx9g5s84c9sbn4n0-clang-21.1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/waa07y3kxzy5wvn5xs5ylib1w0w2f92s-cctools-binutils-darwin-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/f2ng1y7ar7x1iv4k9gj6lkakr68c3iid-apple-sdk-14.4' from 'https://cache.nixos.org'...
copying path '/nix/store/chsf1423kjal32x9jqnf2y9ydh8i3z5x-cctools-binutils-darwin-wrapper-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7ayni2zj0xi0fdwzmdy5alqbq6cl7ivi-nixpkgs/nixpkgs`

### Notify maintainers

@jess @jk

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546015
