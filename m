From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenvAdapters.withCFlags: Passes unsupported arguments to bootstrapped gcc
Date: Fri, 13 Nov 2026 15:39:48 +0000
Message-ID: <587730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587730
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`stdenvAdapters.withCFlags` passes all given flags to every package, including the bootstrap packages - which are intentionally built with minimal features, including without link-time optimisation support. If passing, e.g. `"-flto"`, every bootstrap-built package fails, starting with `expand-response-params`.

### Steps to reproduce

Run the following:
```nix-build --expr 'let pkgs = import <nixpkgs> { overlays = [(final: prev: { stdenv = prev.stdenvAdapters.withCFlags [ "-flto" ] prev.stdenv; })]; }; in pkgs.hello'```
To attempt to build `pkgs.hello` with a tooltree built with link-time optimisation. You should see a long list of failed packages, starting with `expand-response-params`
Alternatively use the flake provided

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          (final: prev: {
            stdenv = prev.stdenvAdapters.withCFlags [ "-flto" ] prev.stdenv;
          })
        ];
      };
    in
    {
      packages.${system}.default = pkgs.hello;
    };
}
```
### Expected behaviour

Expected behaviour - maybe the gcc compiler ignores the LTO flag? I see a few solutions:
- Every package built by the bootstrap gcc without LTO needs to add `-fno-lto` after the end of the overridden NIX_CFLAGS_COMPILE - not sure how feasible this is
- The bootstrap gcc needs to disregard flags that it can't use
-  If this is desired behaviour the `stdenvAdapters.withCFlags` function probably needs to warn users on disabled flags

### Screenshots

_No response_

### Relevant log output
```console
these 108 derivations will be built:
  /nix/store/v13k6zh0drqjfbyvphqwps5blmcljz9a-expand-response-params.drv
  /nix/store/06j518r6f8jm6scdsm28nwas804whr4j-bootstrap-stage-xgcc-gcc-wrapper-16.2.0.drv
  /nix/store/q5plbp0hvwhllc2zqgf7w4kck77w3rni-gnum4-1.4.21.drv
  /nix/store/yzkpyjqg3ixwslmza8vpsj60ln92r5dh-bootstrap-stage-xgcc-stdenv-linux.drv
  /nix/store/0cn46yjk77dzs104wpanbjh6ws2qm657-gmp-6.3.0.drv
  /nix/store/470izqfzirk2y0r2gqr31xqv16428bk9-gnu-config-2024-01-01.drv
  /nix/store/d2ykc650sdy82hasds62s7nxzm4m9sx7-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/3df53mpc7gj1snwcg7zavxg7m5hzh9ry-mpfr-4.2.2.drv
  /nix/store/bwbfjw3jg1k26rwszjs774a8mvz5igah-zlib-1.3.2.drv
  /nix/store/knc37n2sds0h3n4l5fdaash2fsz9pxab-perl-5.42.3.drv
  /nix/store/bqpksfr5k63x2lpr22w97zddz59c967i-bison-3.8.2.drv
  /nix/store/68kx70zfm97ky8j2xgqzxf1lz7j5p5hf-bash-5.3p20.drv
  /nix/store/80hxnz2f7na66p0zd8v17kbw4qps8g3m-texinfo-7.3.drv
  /nix/store/8w7ry211k3772gf8hvhwm7pjnn9dm8jw-libmpc-1.4.1.drv
  /nix/store/98srf41zk33wgib2czmc18l47jfaw0za-libxcrypt-4.5.2.drv
  /nix/store/b8kln4cckki4g324jlz6fsak9aqmv03j-bash-5.3p20.drv
  /nix/store/bv9vsapjk3f3sn0d4gk4c7mfx19jiw69-gettext-1.0.drv
  /nix/store/h610rpvkjznzjk8j8x6zpxpw2gxc9y1q-autoconf-2.69.drv
  /nix/store/l5ndgvpdbzhylhwppnr7jcr9h7xfdjqq-isl-0.20.drv
  /nix/store/v818ksrw3j5020lc1nd03sq08nvdbzqc-patchelf-0.19.2.drv
  /nix/store/wx69ki6x61n6p3nbqnlgmkbkxas0l4gq-which-2.25.drv
  /nix/store/zmssd8hnqkc4bqbvqz2kss5aw6g1k0ar-nuke-refs.drv
  /nix/store/4bn4ybbq10brg0apr51zl6289x35fayn-xgcc-16.2.0.drv
  /nix/store/925zyc4b8vmmv9p8z298ahn01v2w0g6c-expand-response-params.drv
  /nix/store/3fg7grnzknz3ai64p9cnhcflbsflak8y-binutils-2.46.drv
  /nix/store/xvz4rsgahq9fwsh8jnzs2zldjjcihp7v-binutils-wrapper-2.46.drv
  /nix/store/0vc7hadka3caavhbgawa96b48i5i89y0-bootstrap-stage2-gcc-wrapper-16.2.0.drv
  /nix/store/abinf34af6sa0g0d0zgs24y4bp4r74vl-bootstrap-stage2-stdenv-linux.drv
  /nix/store/7cyahkrl5x5wa23dr9v1a48ll5ii1mgk-gnu-config-2024-01-01.drv
  /nix/store/9vk73azc9syc7l6gkhzpajm0m8wnklyp-bootstrap-stage2-stdenv-linux-no-cc.drv
  /nix/store/6jgzyiylzc6hafnpfisfg24ms7w7aa6v-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/0ix3b6bwvxr22qds7ym2756w6v59vn0s-bash-5.3p20.drv
  /nix/store/5lf3a1q943g8nhcw93f5h9swapfs2hjs-setup-hook.sh.drv
  /nix/store/ic5hyyh28zzzpmnh1j7xqnp6lf73j7im-python-setup-hook.sh.drv
  /nix/store/84rxbn20xs38vmjn7mwkdfbyvgclyg66-python3-minimal-3.14.8.drv
  /nix/store/rwah55b0mg9krm7hs44faqa8a9qqs307-bootstrap-stage0-glibc-iconv-minimal-bootstrap.drv
  /nix/store/ib4fpc5i5453zhbj65y3y4yh540kp3m8-libunistring-1.4.2.drv
  /nix/store/p68gj2w13ql37mmpbzpz5krliclbd6wc-libidn2-2.3.8.drv
  /nix/store/z8sm1dnxpv7c00gzj17j52mz4jpf6j5x-linux-headers-7.2.drv
  /nix/store/1dmql3g9j0hxilr8j4fm6d6q6wl9kgv1-glibc-2.44-57.drv
  /nix/store/xppn8g8if4n29ixb1m1bw29ffw5v8z3b-patchelf-0.19.2.drv
  /nix/store/rxpz8c6bvfq5i78v4m3yczpbam6d3s4g-bootstrap-stage3-stdenv-linux-no-cc.drv
  /nix/store/24ncwx8rbyk81115vbmm5dzzvpqil95g-binutils-patchelfed-ld-2.46.drv
  /nix/store/ib9d6jsxyiz5skbv38ixz3gxlkgjzp58-binutils-patchelfed-ld-wrapper-2.46.drv
  /nix/store/x9znm0n8l718ris0ch41hkcmgmxr2sjq-expand-response-params.drv
  /nix/store/yxxc413wkcqfxdwfmf222kjh95c9298m-bootstrap-stage3-gcc-wrapper-16.2.0.drv
  /nix/store/8gm1shy97si7vxyxfz9y0pyr09gbh7dp-bootstrap-stage3-stdenv-linux.drv
  /nix/store/v6gckbnv2c9a4ppqb69vkar8m3fz3sgn-gnu-config-2024-01-01.drv
  /nix/store/1pj1hmc76dmzwqj1idbfxvjda8kw5p4g-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/343y5hpzk6j7c900zd23ipmakzl34jvd-xz-5.8.4.drv
  /nix/store/a46mwf9j545qmcz6wk70bm8svcbrak2k-gmp-6.3.0.drv
  /nix/store/sjgcns1j92ppr84dvf5iqm077naafc4z-mpfr-4.2.2.drv
  /nix/store/36ka6chrs3niizsiq1ardanf8zgblwsj-libmpc-1.4.1.drv
  /nix/store/3719k08fj75jwmhlrp6lwdhzfi900rfn-zlib-1.3.2.drv
  /nix/store/4vw6q1gydkj1fv96xjrw7wg1bkss1d3m-isl-0.20.drv
  /nix/store/czgz4n6g6q43qypb1hvcqaji6sgmgkb7-bash-5.3p20.drv
  /nix/store/a6sh5x2qpqq5y5wka9kfmzm5pirpvcw2-texinfo-7.3.drv
  /nix/store/bd6cmlar16bcwmkqgs9cay9jksl4sdxv-gettext-1.0.drv
  /nix/store/4yrfi9hni6g0nvrpff33klhs5z41lcvg-gcc-16.2.0.drv
  /nix/store/nyam5nwllzb7h86469b4pxd5gyxshwxx-expand-response-params.drv
  /nix/store/3d97p9mc6br45y5p92001rli8gjm1s84-bootstrap-stage4-gcc-wrapper-16.2.0.drv
  /nix/store/2a1w6lm9cyp2jvw969rpji732zdkzwsz-bootstrap-stage4-stdenv-linux.drv
  /nix/store/gz2abj7kn7h6q4lnpggd7nh0myxjkmdz-bootstrap-stage4-stdenv-linux-no-cc.drv
  /nix/store/ka64syi4gp098b1x7iry8mvsx1scganl-gnu-config-2024-01-01.drv
  /nix/store/66fys2id40nsf7i6qspn2fvjpjqlph0h-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/hazjj6k8jcl6ps3p97ajc2gi75ww0pn5-autoconf-2.73.drv
  /nix/store/86x7s2hsbjgrwydq1r5n0iswhqah6ysw-automake-1.18.1.drv
  /nix/store/9c4b4zg7zfr8bvkbd6xpsfpcaj6bb0gj-bash-5.3p20.drv
  /nix/store/jxvs87zm6vshray7cm8xx6bla7zs3zx6-attr-2.6.0.drv
  /nix/store/32s205ggzcbrlc8kbg9bmw3w878gw9g7-acl-2.4.0.drv
  /nix/store/m2phv8650ppx8md9rx6cz5yzxhlah4ia-gmp-with-cxx-6.3.0.drv
  /nix/store/wra9n9q36rkxwkkd2vhiwjkmbwkyfy9l-xz-5.8.4.drv
  /nix/store/dk5vysi3zwdyp3jfjhh3ns9j3adbr06c-coreutils-9.12.drv
  /nix/store/72nw33n6is24ind1m1b9w3w3bzaf1h1r-version-check-hook.drv
  /nix/store/d36dyanyqa2573nx6pq2iqrf32p7h2s4-file-5.48.drv
  /nix/store/qld76xracgp1x66hd3x7xvy9zsysypjn-libtool-2.6.2.drv
  /nix/store/jypj82hfsd66gfn9p4hz2b409303l2g8-autoreconf-hook.drv
  /nix/store/2cr0nwkjgwnkv6f23i93nm6l2j50pslc-bzip2-1.0.8.drv
  /nix/store/7q56w34i9cbysigjczy9a4q4n9cfad44-gzip-1.15.drv
  /nix/store/a55dyxqc65kxzadcxbfnmy1z9mrn6pys-locales-setup-hook.sh.drv
  /nix/store/66wnnn5s0jf3gqxksmml3bc7w276ci5v-glibc-locales-2.44-57.drv
  /nix/store/mgv9d9lf2igmsvhqm2x60bikq592sigq-pcre2-10.49.drv
  /nix/store/r2y5075barmqwkqzsw2wdxa0s120bm0k-glibc-iconv-2.44.drv
  /nix/store/bmxhlbf89fihb7pr0l3v17cp7r3r4zrm-gnugrep-3.12.drv
  /nix/store/sh1gm5czz5g0k6v4kd9lncmki6ypjck9-binutils-2.46.drv
  /nix/store/7y3ywaldmbgkgiwq59naan72blya7a58-binutils-wrapper-2.46.drv
  /nix/store/k30r8jbnzfmlh4rrabyzji8dyp9hd8a5-gcc-wrapper-16.2.0.drv
  /nix/store/mdvzwj7jlah1q3fhk9r43kmywg4mh4bz-gnutar-1.35.drv
  /nix/store/pfwi7xcbpb7w3dz4jxsf9adfpk48sjwa-patchelf-0.19.2.drv
  /nix/store/kwd7xgwrzsfzk4fyhnnk877myc5n3acf-lzip-1.26.drv
  /nix/store/zi4r52k3ch9bss0j7lpkd6pinv3wwvjk-ed-1.22.6.drv
  /nix/store/qrxp0vp7rc2jx6p8xcvmrw24v635zvkn-patch-2.8.drv
  /nix/store/acm9mk7msggsl7bmiwlhmdrf8nnyislq-pkg-config-role-hook.drv
  /nix/store/r6bk9rxzmax2ps266zymfxakcm9hbl6k-add-flags.sh.drv
  /nix/store/xxbb53837gsswl5vvm5j8si1xry6xfa1-pkgs-config-setup-hook.drv
  /nix/store/yaagq35i3xyvjd0lsljaksmbp21yfns1-pkg-config-0.29.2.drv
  /nix/store/5j45krag5pip1hzfl5wsh7g7fd2qv33a-expand-response-params.drv
  /nix/store/zzpixv5r1nqq9zjyipd0d0r8rxbfmjn2-utils.bash.drv
  /nix/store/sqyr6kna7gd3cniq16dczjpb44y4m66y-pkg-config-wrapper-0.29.2.drv
  /nix/store/r6xy666m7ha0mf6m1aq6ahny7hk8432g-gnumake-4.4.1.drv
  /nix/store/s1r58yfj2lcpz8wqahzfrma2ymc91h7r-findutils-4.11.0.drv
  /nix/store/w2nr6r3rqlc4ffpazlxica1lb2v9mnfg-gnused-4.10.drv
  /nix/store/w810rbss5kkag2p55yfyc14ym52n51hc-gawk-5.4.1.drv
  /nix/store/wi59vjbcz6qjvs81wa3qd88nhnb4shvd-diffutils-3.12.drv
  /nix/store/54irg01kr0a8rwy9z70jallck2491bsx-stdenv-linux.drv
  /nix/store/a2jji73pn5mnyzdgl34idr2ya9ciqxdz-stdenv-linux-no-cc.drv
  /nix/store/77141ny2is0s5i8pqalk8kph8y32fj5p-version-check-hook.drv
  /nix/store/q7ybcd2icv2rq1cbrzf74vghjl9y3vqh-hello-2.12.3.drv
building '/nix/store/q5plbp0hvwhllc2zqgf7w4kck77w3rni-gnum4-1.4.21.drv'...
building '/nix/store/v818ksrw3j5020lc1nd03sq08nvdbzqc-patchelf-0.19.2.drv'...
building '/nix/store/bwbfjw3jg1k26rwszjs774a8mvz5igah-zlib-1.3.2.drv'...
building '/nix/store/v13k6zh0drqjfbyvphqwps5blmcljz9a-expand-response-params.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/yz0slq7s5s7x48xbnf3vkbfmwakqdz09-m4-1.4.21.tar.bz2
structuredAttrs is enabled
structuredAttrs is enabled
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/jx5l9az13nkwk5sxv5f3h61bz4hc600v-patchelf-0.19.2.tar.bz2
Running phase: unpackPhase
unpacking source archive /nix/store/13vkic2v8zac4m6p38asdhasb3xylv07-zlib-1.3.2.tar.gz
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
source root is zlib-1.3.2
no configure script, doing nothing
Running phase: buildPhase
setting SOURCE_DATE_EPOCH to timestamp 1771332426 of file "zlib-1.3.2/zutil.h"
Running phase: patchPhase
applying patch /nix/store/0rw1qmkghff7lf6lm75c6i0pi7jrm2jm-export-variable.patch
patching file configure
source root is patchelf-0.19.2
applying patch /nix/store/28hg7v3lmbl7bpddfc5gzpxxph79lism-mingw-shared.patch
patching file configure
Hunk #1 succeeded at 305 (offset 62 lines).
applying patch /nix/store/g1zsx66259am5yg3bypr5ini6jpqvgsh-cve-2026-85091.patch
patching file gzwrite.c
setting SOURCE_DATE_EPOCH to timestamp 1790858009 of file "patchelf-0.19.2/tests/many-syms.c"
cc1: error: LTO support has not been enabled in this configuration
error: Cannot build '/nix/store/v13k6zh0drqjfbyvphqwps5blmcljz9a-expand-response-params.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jfzcha1y3nyx8mvpwg1ax1hc6qj7qq63-expand-response-params
       Last 8 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > cc1: error: LTO support has not been enabled in this configuration
       For full logs, run:
         nix log /nix/store/v13k6zh0drqjfbyvphqwps5blmcljz9a-expand-response-params.drv
error: Cannot build '/nix/store/06j518r6f8jm6scdsm28nwas804whr4j-bootstrap-stage-xgcc-gcc-wrapper-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hzz24f07yyb8pwkgl0ymkjic6v34j6yj-bootstrap-stage-xgcc-gcc-wrapper-16.2.0
error: Cannot build '/nix/store/3fg7grnzknz3ai64p9cnhcflbsflak8y-binutils-2.46.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/376hzjwssv68arm09pzd025f5wsayk7l-binutils-2.46-dev
         /nix/store/7xgxc8al9wiwfnv8ml8i1i1ainmj9x8m-binutils-2.46-lib
         /nix/store/bvkxwbni5gb4hbgbgcjd7wias4dsfmd5-binutils-2.46-man
         /nix/store/hzj3vwbrmrlffffpcd6c6j780ksmzwda-binutils-2.46-info
         /nix/store/jspqm16ghhddcvklkp07dwlkwps9fbz8-binutils-2.46
error: Cannot build '/nix/store/3fg7grnzknz3ai64p9cnhcflbsflak8y-binutils-2.46.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/376hzjwssv68arm09pzd025f5wsayk7l-binutils-2.46-dev
         /nix/store/7xgxc8al9wiwfnv8ml8i1i1ainmj9x8m-binutils-2.46-lib
         /nix/store/bvkxwbni5gb4hbgbgcjd7wias4dsfmd5-binutils-2.46-man
         /nix/store/hzj3vwbrmrlffffpcd6c6j780ksmzwda-binutils-2.46-info
         /nix/store/jspqm16ghhddcvklkp07dwlkwps9fbz8-binutils-2.46
error: Cannot build '/nix/store/yzkpyjqg3ixwslmza8vpsj60ln92r5dh-bootstrap-stage-xgcc-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mk1244x57d6dkimvycf0lj6d4c6nvk8d-bootstrap-stage-xgcc-stdenv-linux
error: Cannot build '/nix/store/4bn4ybbq10brg0apr51zl6289x35fayn-xgcc-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/51nap80p1rhrlhvsyxrhpmnkbmpa704c-xgcc-16.2.0-lib
         /nix/store/6h3yhvq7sp9mdlqpr5dnv6ycgz2r0chs-xgcc-16.2.0-libgcc
         /nix/store/9m47v2l171sla7h7fz3126magq78p0gn-xgcc-16.2.0-info
         /nix/store/m5i3fk0mi8apwvy5wyq44zv9717cqcx5-xgcc-16.2.0-checksum
         /nix/store/wgmzc0p6s1l8ialxp81zichs6k6yrjiq-xgcc-16.2.0-man
         /nix/store/xd7wicypmzh436j3xkm99y5hzi542c79-xgcc-16.2.0
error: Cannot build '/nix/store/4bn4ybbq10brg0apr51zl6289x35fayn-xgcc-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/51nap80p1rhrlhvsyxrhpmnkbmpa704c-xgcc-16.2.0-lib
         /nix/store/6h3yhvq7sp9mdlqpr5dnv6ycgz2r0chs-xgcc-16.2.0-libgcc
         /nix/store/9m47v2l171sla7h7fz3126magq78p0gn-xgcc-16.2.0-info
         /nix/store/m5i3fk0mi8apwvy5wyq44zv9717cqcx5-xgcc-16.2.0-checksum
         /nix/store/wgmzc0p6s1l8ialxp81zichs6k6yrjiq-xgcc-16.2.0-man
         /nix/store/xd7wicypmzh436j3xkm99y5hzi542c79-xgcc-16.2.0
error: Cannot build '/nix/store/4bn4ybbq10brg0apr51zl6289x35fayn-xgcc-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/51nap80p1rhrlhvsyxrhpmnkbmpa704c-xgcc-16.2.0-lib
         /nix/store/6h3yhvq7sp9mdlqpr5dnv6ycgz2r0chs-xgcc-16.2.0-libgcc
         /nix/store/9m47v2l171sla7h7fz3126magq78p0gn-xgcc-16.2.0-info
         /nix/store/m5i3fk0mi8apwvy5wyq44zv9717cqcx5-xgcc-16.2.0-checksum
         /nix/store/wgmzc0p6s1l8ialxp81zichs6k6yrjiq-xgcc-16.2.0-man
         /nix/store/xd7wicypmzh436j3xkm99y5hzi542c79-xgcc-16.2.0
error: Cannot build '/nix/store/h610rpvkjznzjk8j8x6zpxpw2gxc9y1q-autoconf-2.69.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zhg6hwjkx1sai81lc0ddkbn8x352kn39-autoconf-2.69
error: Cannot build '/nix/store/24ncwx8rbyk81115vbmm5dzzvpqil95g-binutils-patchelfed-ld-2.46.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cmc1gzhpd2rjnc82hm7wx1iavkg80606-binutils-patchelfed-ld-2.46
error: Cannot build '/nix/store/0vc7hadka3caavhbgawa96b48i5i89y0-bootstrap-stage2-gcc-wrapper-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/60kjj7spi5zxarsiphv6xsqj7w9n89h6-bootstrap-stage2-gcc-wrapper-16.2.0
         /nix/store/r0aamq3ga5fi3xhjkah4dpz7skxjs4mf-bootstrap-stage2-gcc-wrapper-16.2.0-info
         /nix/store/rah1kd0iqx7j41s00lsv30s2khvdzd0g-bootstrap-stage2-gcc-wrapper-16.2.0-man
error: Cannot build '/nix/store/yxxc413wkcqfxdwfmf222kjh95c9298m-bootstrap-stage3-gcc-wrapper-16.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3l3jyi4b0jac72ak1pnha73i39ghln1x-bootstrap-stage3-gcc-wrapper-16.2.0
         /nix/store/5hbwr1sklsch0zv53ypr0jmk3ls29800-bootstrap-stage3-gcc-wrapper-16.2.0-man
         /nix/store/a24cqzzhnfvnipa0hq2vah6d7a3dp4m3-bootstrap-stage3-gcc-wrapper-16.2.0-info
error: Cannot build '/nix/store/1dmql3g9j0hxilr8j4fm6d6q6wl9kgv1-glibc-2.44-57.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3la8d554ziqrg20wi69xlz522vkhqj38-glibc-2.44-57-debug
         /nix/store/83wjd6mwj36g2yknc6vsxcld83jfch12-glibc-2.44-57-bin
         /nix/store/h1acwz1hxir4kv06ms161ivqm5gnhvdc-glibc-2.44-57
         /nix/store/jbl3dl08apf59la5qy0sj4n89h8n0qxr-glibc-2.44-57-getent
         /nix/store/mvwcvz36bbchx6xnqmhb54ykxlbv7p18-glibc-2.44-57-dev
         /nix/store/qy3y98bzyxs0phaljfnrqhq2kaimwqvd-glibc-2.44-57-static
error: Cannot build '/nix/store/1dmql3g9j0hxilr8j4fm6d6q6wl9kgv1-glibc-2.44-57.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3la8d554ziqrg20wi69xlz522vkhqj38-glibc-2.44-57-debug
         /nix/store/83wjd6mwj36g2yknc6vsxcld83jfch12-glibc-2.44-57-bin
         /nix/store/h1acwz1hxir4kv06ms161ivqm5gnhvdc-glibc-2.44-57
         /nix/store/jbl3dl08apf59la5qy0sj4n89h8n0qxr-glibc-2.44-57-getent
         /nix/store/mvwcvz36bbchx6xnqmhb54ykxlbv7p18-glibc-2.44-57-dev
         /nix/store/qy3y98bzyxs0phaljfnrqhq2kaimwqvd-glibc-2.44-57-static
error: Cannot build '/nix/store/470izqfzirk2y0r2gqr31xqv16428bk9-gnu-config-2024-01-01.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wmc19mxjp7xkbb3bzyr3fsawclj7645y-gnu-config-2024-01-01
error: Cannot build '/nix/store/a2jji73pn5mnyzdgl34idr2ya9ciqxdz-stdenv-linux-no-cc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f3jdlnjv1pzsib34xvy7qakzvy2r9v7f-stdenv-linux-no-cc
error: Cannot build '/nix/store/54irg01kr0a8rwy9z70jallck2491bsx-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/prrslngm22r52x4a8mpky25bvighlkja-stdenv-linux
error: Cannot build '/nix/store/q7ybcd2icv2rq1cbrzf74vghjl9y3vqh-hello-2.12.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ra8f1hfk4izqjwcig5gd518qy1wcgm40-hello-2.12.3
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`

### Notify maintainers

@NixOS/stdenv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587730
