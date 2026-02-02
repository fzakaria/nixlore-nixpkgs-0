From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pcre2-py
Date: Mon, 02 Feb 2026 23:19:43 +0000
Message-ID: <486413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486413
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

The package is dependent on `haskellPackages.memfd`, which is broken because the
current version `1.0.1.3` (which is also the latest), has requirements
incompatible with the current version of `ghc`, which itself bundles a newer
version of `base` than what is "permitted". As such, this package doesn't build
either.

I am not familiar with the ecosystem, much less Haskell-world. Does this package
really need `haskellPackages.memfd`, and if so, for what, as it is not obvious.
Building with a jailbroken version to get around the versioning requirements,
shows that it only ends up in `$out/nix-support/propagated-build-inputs`, but
has no immediate use in the package itself. Since the package upstream has not
been updated, if the package must remain, a patched or jailbroken version must
be used.

What about `haskellPackages.bz2`? Is that even needed? I see the same where it
is only a propagated-build-input, but nothing more.

This is all to try to get this package building again.
```nix
let
  # Pinned version of `nixos-25.11`.
  pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/63590ac958a8af30ebd52c7a0309d8c52a94dd77") { };

  inherit (pkgs.haskell.lib) doJailbreak;
in
pkgs.python3.pkgs.pcre2-py.override (prev: {
  haskellPackages = prev.haskellPackages // {
    # `meta.broken` is still set to `true`, so building
    # still requires setting `NIXPKGS_ALLOW_BROKEN=1`.
    memfd = doJailbreak prev.haskellPackages.memfd;
  };
})
```
```sh
NIXPKGS_ALLOW_BROKEN=1 nix-build --extra-experimental-features 'flakes' --expr '
  let
    # Pinned version of `nixos-25.11`.
    pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/63590ac958a8af30ebd52c7a0309d8c52a94dd77") { };

    inherit (pkgs.haskell.lib) doJailbreak;
  in
  pkgs.python3.pkgs.pcre2-py.override (prev: {
    haskellPackages = prev.haskellPackages // {
      # `meta.broken` is still set to `true`, so building
      # still requires setting `NIXPKGS_ALLOW_BROKEN=1`.
      memfd = doJailbreak prev.haskellPackages.memfd;
    };
  })
'
##########################################################################################################
/nix/store/124ni2w9hjbigsi7q1pizz7lzzm3ycmx-python3.13-pcre2-py-0.5.2
```
```sh
nix --extra-experimental-features 'nix-command' why-depends --all --precise $(realpath result) /nix/store/bc1k4ics3asmp8cr9bsry70fr0ilp59b-memfd-1.0.1.3
########################################################################################################################################################
/124ni2w9hjbigsi7q1pizz7lzzm3ycmx-python3.13-pcre2-py-0.5.2
└───nix-support/propagated-build-inputs: …1h9krf6d-bz2-1.0.1.2 /nix/store/bc1k4ics3asmp8cr9bsry70fr0ilp59b-memfd-1.0.1.3 /nix/store/xl596k…
    → /bc1k4ics3asmp8cr9bsry70fr0ilp59b-memfd-1.0.1.3
```
```sh
nix-store --query --references result
###################################################################################
/nix/store/11j6fqzk02q0gwiiirhyiwfi3k5z9m11-editline-1.17.1-unstable-2025-05-24-dev
/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66
/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11
/nix/store/7x0g2qfd1652r94fzyg9l9a5y59m5pcm-python3.13-requests-2.32.5
/nix/store/9wfls6kxfzmcydcq6c28z6l75fvmw83x-libedit-20251016-3.1-dev
/nix/store/azs24y9ddb7h5q2ar8bxjhdghaxjxkms-bzip2-1.0.8-dev
/nix/store/bc1k4ics3asmp8cr9bsry70fr0ilp59b-memfd-1.0.1.3
/nix/store/fm1ik9zy2yjibkvfysdq7drlm9ii6ki0-readline-8.3p1-dev
/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46
/nix/store/h0had6ah5ka1wahx34nxdzylghz53lpl-pcre2-10.46-dev
/nix/store/lfxk70pvy4b85qiwpk5yfcw9bxrd4hb7-libz-1.2.8.2025.03.07-dev
/nix/store/xl596knhwvyn7p2pphrwcgl4y5lyysl8-python3.13-build-1.3.0
/nix/store/z0hhjzf9ir3rv7prain6aljl1h9krf6d-bz2-1.0.1.2
/nix/store/124ni2w9hjbigsi7q1pizz7lzzm3ycmx-python3.13-pcre2-py-0.5.2
```
```sh
nix-store --query --requisites result
###################################################################################
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8
/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66
/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46
/nix/store/02ks2chg9q0yw4sfzrpns2jmrv1cakvi-pcre2-10.46-bin
/nix/store/vk4w39782jfqmxb1nzrgmvh8zwf7ba32-editline-1.17.1-unstable-2025-05-24
/nix/store/11j6fqzk02q0gwiiirhyiwfi3k5z9m11-editline-1.17.1-unstable-2025-05-24-dev
/nix/store/2p91cylbmdv4si5j818pnsg6qcbgin72-openssl-3.6.0
/nix/store/nymigg679qmp97i3gilldx27p3ylfqy9-zlib-1.3.1
/nix/store/8bh8g107igzm703ib6vhslnagm1j47km-sqlite-3.50.4
/nix/store/8hsj833zsm1bxhg49kykya3gn6gpp8jg-expat-2.7.3
/nix/store/c86nvwib4x4w4lkd3qw2aw40a354b6yd-libffi-3.5.2
/nix/store/cwnb9q1xpw5rzss11pwjlz65jpl6m41d-mpdecimal-4.0.1
/nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8
/nix/store/n600a20z97mhhdnry40lp47nmnv16py5-gcc-14.3.0-libgcc
/nix/store/gnpwfj9gpk8ll7dhf65a6r5gjbs4qbap-gcc-14.3.0-lib
/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5
/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1
/nix/store/hd4ff821999qr8iazn8fb42y0zzaarfp-xz-5.8.1
/nix/store/hdy5qs834h84dhb85hxjss6mgqjjbx11-util-linux-minimal-2.41.3-lib
/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3
/nix/store/m3954qff15v7z1l6lpyqf8v2h47c7hv2-mailcap-2.1.54
/nix/store/xh1ff9c9c0yv1wxrwa5gnfp092yagh7v-tzdata-2025b
/nix/store/znzrrwird7n8vkapi0rp4acv27j3ky01-gdbm-1.26-lib
/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11
/nix/store/9125mj218kpx6yavnxfy02lkg2dznddc-python3.13-charset-normalizer-3.4.3
/nix/store/b8xwwa4ap3nrfg4mxpkq7vnnxxsdwybk-python3.13-idna-3.11
/nix/store/i1r74a8g2jhvm11z2q0y8lm8mgv77hwx-python3.13-urllib3-2.5.0
/nix/store/gllry7rx4yrx76ajx25k3ap4pd5i57fy-nss-cacert-3.117
/nix/store/nk3xh46ardliccm3w2sq3k10pga2znyq-python3.13-certifi-2025.07.14
/nix/store/7x0g2qfd1652r94fzyg9l9a5y59m5pcm-python3.13-requests-2.32.5
/nix/store/3b6pgapxkwlchgz532qd5dyrqq5jwj9w-ncurses-6.5-man
/nix/store/hcjy3bl88bqv1h5w6cpm7f9ffd5d9myj-ncurses-6.5-dev
/nix/store/rdpjcrbyvr50lwls8ka7zb30vy13npva-libedit-20251016-3.1
/nix/store/9wfls6kxfzmcydcq6c28z6l75fvmw83x-libedit-20251016-3.1-dev
/nix/store/2xq4b1wjl6yklsqs86mf95lg9j8mbxvl-bzip2-1.0.8-bin
/nix/store/azs24y9ddb7h5q2ar8bxjhdghaxjxkms-bzip2-1.0.8-dev
/nix/store/f43k3lffqlz3n864inxz8zf28jvks1q6-bash-interactive-5.3p3
/nix/store/y2lkwk8cf026z1kwy6plnnqlx60cb6sb-ghc-9.10.3-doc
/nix/store/akxq5fjh6h4w5if23vmy0xbjdcn2n486-memfd-1.0.1.3-doc
/nix/store/h3ym1djd09qj69rp1856j1wkm11s7sis-expand-response-params
/nix/store/nzc8kr9n8n7q5vhy21zd7h75pxc13xnj-attr-2.5.2
/nix/store/1m2538ssahl82arv04ix6pb2slwvr9c8-acl-2.3.2
/nix/store/64smirwq99rm5pha7jadx23gixxg53hr-gmp-with-cxx-6.3.0
/nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8
/nix/store/ijmp8r14ivvzk5r95lwx49bbv089003g-glibc-2.40-66-bin
/nix/store/7iwv8dcgsjmkrnn752hnfdxh3f7wahmd-linux-headers-6.16.7
/nix/store/k1dm6p29kx4x6zrirfq0cyngixl4q20n-glibc-2.40-66-dev
/nix/store/b29d2ccbr6qycgkc4nl7zg2w7kfg31l5-binutils-2.44-lib
/nix/store/v9zpzmigqkcjrw1jpf0zjc49y47cm55s-binutils-2.44
/nix/store/4dh4138m8gbp56kh63j2pwgsfhf5l8v7-binutils-wrapper-2.44
/nix/store/z658zzyxfc8106bjl5svssvsjvk513yj-gmp-with-cxx-6.3.0
/nix/store/6farzprpiv1y9c10pj4bq9jf9lg8jm0m-gmp-with-cxx-6.3.0-dev
/nix/store/8z0ww3b686cgn5pr7c4wx25fnqcgfvz6-nettle-3.10.2
/nix/store/bj1fd343xmkrcnz3mwpb0fjmp7kd74rw-libtasn1-4.20.0
/nix/store/brbah71fwzv8lw32x2fi5rwqkv3d4d88-p11-kit-0.25.10
/nix/store/fslw9s2458hz0wrj22p3gghsirz5nh40-dns-root-data-2025-04-14
/nix/store/y3q8v8j886qvx1hjqwh03zx8z9biq75k-libevent-2.1.12
/nix/store/qfcrlcmjanvjkmv8lfy9zhx80hsf7q1q-unbound-1.24.2-lib
/nix/store/z0hrn94xmiy2pag3p2yl4a23d6q6jqz3-gnutls-3.8.11
/nix/store/4lw4fxqxxfvnab7k4fdxxf3avgs484kw-libmicrohttpd-1.0.2
/nix/store/fh6cy6kbmm2f9g2ghd5kqjk74blynvmf-zstd-1.5.7
/nix/store/vlrgb22q1gv589qd087f1g5n3h9bahwz-libxml2-2.15.1
/nix/store/9kf1rh7wqqi49y4m27q7fp3spji3a8dp-libarchive-3.8.4-lib
/nix/store/9m1bfv4qbxcwx8snkffxpnk3glbaf0x9-json-c-0.18
/nix/store/a5lq0gs8rh2crrfdgji2a41287kanxik-ngtcp2-1.17.0
/nix/store/81cd3pck3chqgancpb90vf63d5njr1w9-publicsuffix-list-0-unstable-2025-10-08
/nix/store/b38hlmjbl9kalssgghh2m0zxngjymi31-libpsl-0.21.5
/nix/store/b506k5g7g91zxzzhd7kcq1fhyh93nzn0-nghttp3-1.12.0
/nix/store/g9h09q6k6nwgr8nddl08xdvg4p6iin3i-libssh2-1.11.1
/nix/store/sv2j8x1n1hn3wp7snjygmcl3hfa6r7pf-keyutils-1.6.3-lib
/nix/store/m6c6mzcdzvlds090mjhzvqs25h1s75gh-krb5-1.22.1-lib
/nix/store/p1kk43gcgrrhhz58nkpy84hjrjgwdg7a-nghttp2-1.67.1-lib
/nix/store/zhgf7y30am36zsc3kpr756v18jp3lwf0-brotli-1.1.0-lib
/nix/store/p7armmn3dmsbjk0wap587d9y58yc7v08-curl-8.17.0
/nix/store/v6v4r40nfy7inyr36yckidhi6ngh0k6p-elfutils-0.194
/nix/store/5vmfna48xckizi68nylc22wxilgmd3wx-elfutils-0.194-bin
/nix/store/p6nywinxl7sscmb9g39qppqqzmq9l2yg-setup-debug-info-dirs-hook
/nix/store/6qi48rzqadr9fxz1zj51mclp5iivvkrd-elfutils-0.194-dev
/nix/store/f92cfg0jqfyxg44hp346gy1bwyknwxpj-libffi-3.5.2-dev
/nix/store/n8f6dc226f3z0yz8b7yh2ksi5gx70mha-numactl-2.0.18
/nix/store/m90s9w4nibi3n18z741fs4khn69wb549-numactl-2.0.18-dev
/nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12
/nix/store/dj87i8i44mg001c2fnsd3968gc95j3bg-gmp-6.3.0
/nix/store/2pk46ak49mz2fi7wj2xzbf391dg2i5bf-mpfr-4.2.2
/nix/store/5lm3knvzk8xci9f6xn6v6agwzhw3vckc-libmpc-1.3.1
/nix/store/g2lakh6y8rcv9hh2mslld6p9fca1xbq7-isl-0.20
/nix/store/m1k4nxs8r0fl0pjxqp5n37vxgms7gdlb-gcc-14.3.0
/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0
/nix/store/dvxlv5gyy34bqi10nzi9a7i99vbv7yiq-ghc-9.10.3
/nix/store/bc1k4ics3asmp8cr9bsry70fr0ilp59b-memfd-1.0.1.3
/nix/store/fm1ik9zy2yjibkvfysdq7drlm9ii6ki0-readline-8.3p1-dev
/nix/store/h0had6ah5ka1wahx34nxdzylghz53lpl-pcre2-10.46-dev
/nix/store/v2292ihy25gkfkfsc06z4aj1lfsv3wyy-libz-1.2.8.2025.03.07
/nix/store/lfxk70pvy4b85qiwpk5yfcw9bxrd4hb7-libz-1.2.8.2025.03.07-dev
/nix/store/dr1cmb6xlzgcankkp7xmkpqv2y41nhyk-python3.13-packaging-25.0
/nix/store/grrpikciv28k6cvyck2m72d4apsn4rsj-python3.13-pyproject-hooks-1.2.0
/nix/store/xl596knhwvyn7p2pphrwcgl4y5lyysl8-python3.13-build-1.3.0
/nix/store/s5vvgdzg25g869ignf0b8kijxmcwpwgm-bz2-1.0.1.2-data
/nix/store/znfiy8rr79xyfchc0q7l6sbb78vr50x3-bz2-1.0.1.2-doc
/nix/store/z0hhjzf9ir3rv7prain6aljl1h9krf6d-bz2-1.0.1.2
/nix/store/124ni2w9hjbigsi7q1pizz7lzzm3ycmx-python3.13-pcre2-py-0.5.2
```
Reproducing the build log for below is done with:
```sh
NIXPKGS_ALLOW_BROKEN=1 nix-build --extra-experimental-features 'flakes' --expr '
  (import (builtins.getFlake "github:NixOS/nixpkgs/63590ac958a8af30ebd52c7a0309d8c52a94dd77") { }).python3.pkgs.pcre2-py
'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
unpacking 'github:NixOS/nixpkgs/63590ac958a8af30ebd52c7a0309d8c52a94dd77' into the Git cache...
these 3 derivations will be built:
  /nix/store/5v96sg79f576s96ay13q19adin2ds3b1-haskell-generic-builder-test-wrapper.sh.drv
  /nix/store/gnhm1frsdb5s6c9naaf5i3h1agfn3r9y-memfd-1.0.1.3.drv
  /nix/store/xvwv4p2q2233dnyxysapppgdzqr5s77d-python3.13-pcre2-py-0.5.2.drv
these 179 paths will be fetched (390.7 MiB download, 3.5 GiB unpacked):
  /nix/store/1m2538ssahl82arv04ix6pb2slwvr9c8-acl-2.3.2
  /nix/store/nzc8kr9n8n7q5vhy21zd7h75pxc13xnj-attr-2.5.2
  /nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3
  /nix/store/f43k3lffqlz3n864inxz8zf28jvks1q6-bash-interactive-5.3p3
  /nix/store/v9zpzmigqkcjrw1jpf0zjc49y47cm55s-binutils-2.44
  /nix/store/b29d2ccbr6qycgkc4nl7zg2w7kfg31l5-binutils-2.44-lib
  /nix/store/4dh4138m8gbp56kh63j2pwgsfhf5l8v7-binutils-wrapper-2.44
  /nix/store/zhgf7y30am36zsc3kpr756v18jp3lwf0-brotli-1.1.0-lib
  /nix/store/z0hhjzf9ir3rv7prain6aljl1h9krf6d-bz2-1.0.1.2
  /nix/store/s5vvgdzg25g869ignf0b8kijxmcwpwgm-bz2-1.0.1.2-data
  /nix/store/znfiy8rr79xyfchc0q7l6sbb78vr50x3-bz2-1.0.1.2-doc
  /nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8
  /nix/store/2xq4b1wjl6yklsqs86mf95lg9j8mbxvl-bzip2-1.0.8-bin
  /nix/store/azs24y9ddb7h5q2ar8bxjhdghaxjxkms-bzip2-1.0.8-dev
  /nix/store/g35r73rnpfxq5alf7jlyibl4j5lf222y-cmake-4.1.2
  /nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8
  /nix/store/04bghfs59kkdk1fcxfhbyjxvdmc4lb5i-curl-8.17.0
  /nix/store/p7armmn3dmsbjk0wap587d9y58yc7v08-curl-8.17.0
  /nix/store/s90dx4anzn7vkmzl28hx60x7yzg305ys-die-hook
  /nix/store/7ylvy12ylwy8wxya9i2ly8qkhiz7173r-diffutils-3.12
  /nix/store/fslw9s2458hz0wrj22p3gghsirz5nh40-dns-root-data-2025-04-14
  /nix/store/p0ib2l9pmw272c9lhyljix1r5b5a9w4v-ed-1.22.2
  /nix/store/vk4w39782jfqmxb1nzrgmvh8zwf7ba32-editline-1.17.1-unstable-2025-05-24
  /nix/store/11j6fqzk02q0gwiiirhyiwfi3k5z9m11-editline-1.17.1-unstable-2025-05-24-dev
  /nix/store/v6v4r40nfy7inyr36yckidhi6ngh0k6p-elfutils-0.194
  /nix/store/5vmfna48xckizi68nylc22wxilgmd3wx-elfutils-0.194-bin
  /nix/store/6qi48rzqadr9fxz1zj51mclp5iivvkrd-elfutils-0.194-dev
  /nix/store/xl89cjk26jwd78ga8sffdgp2f5mcav83-ensure-newer-sources-hook
  /nix/store/h3ym1djd09qj69rp1856j1wkm11s7sis-expand-response-params
  /nix/store/8hsj833zsm1bxhg49kykya3gn6gpp8jg-expat-2.7.3
  /nix/store/30k6wlj854gb3rw7ny2rj3fixn8xrx6p-file-5.45
  /nix/store/6hcyzg88adcz37hn5pslwb06ck6pnq07-findutils-4.10.0
  /nix/store/gh0ijwnyv6csn59yars8z8kxbnd31y8f-gawk-5.3.2
  /nix/store/m1k4nxs8r0fl0pjxqp5n37vxgms7gdlb-gcc-14.3.0
  /nix/store/gnpwfj9gpk8ll7dhf65a6r5gjbs4qbap-gcc-14.3.0-lib
  /nix/store/n600a20z97mhhdnry40lp47nmnv16py5-gcc-14.3.0-libgcc
  /nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0
  /nix/store/znzrrwird7n8vkapi0rp4acv27j3ky01-gdbm-1.26-lib
  /nix/store/1cjh3hx47dms7pakjc762brbgi53adjr-gettext-0.25.1
  /nix/store/dvxlv5gyy34bqi10nzi9a7i99vbv7yiq-ghc-9.10.3
  /nix/store/y2lkwk8cf026z1kwy6plnnqlx60cb6sb-ghc-9.10.3-doc
  /nix/store/2lalvc104lladjsl0iwbc8592w0p8c7j-git-minimal-2.51.2
  /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66
  /nix/store/ijmp8r14ivvzk5r95lwx49bbv089003g-glibc-2.40-66-bin
  /nix/store/k1dm6p29kx4x6zrirfq0cyngixl4q20n-glibc-2.40-66-dev
  /nix/store/64zw8gswdqli6d5jcklisic0f3xgjjdd-glibc-locales-2.40-66
  /nix/store/dj87i8i44mg001c2fnsd3968gc95j3bg-gmp-6.3.0
  /nix/store/64smirwq99rm5pha7jadx23gixxg53hr-gmp-with-cxx-6.3.0
  /nix/store/z658zzyxfc8106bjl5svssvsjvk513yj-gmp-with-cxx-6.3.0
  /nix/store/6farzprpiv1y9c10pj4bq9jf9lg8jm0m-gmp-with-cxx-6.3.0-dev
  /nix/store/yhwnzyhfqd9ficmxmbbryp2s8ymkzmdf-gnu-config-2024-01-01
  /nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12
  /nix/store/bw02qy5hlr6a12p5f2apkk79204n20yh-gnumake-4.4.1
  /nix/store/rm3yhwgahfrmshmcrv6cr28x4rz7881s-gnused-4.9
  /nix/store/l5ibq1yp8m7jibzgqbmpc46hkcnvv8fq-gnutar-1.35
  /nix/store/z0hrn94xmiy2pag3p2yl4a23d6q6jqz3-gnutls-3.8.11
  /nix/store/0hq8fc3ihp7clficpl72lxybfb23qvfc-gzip-1.14
  /nix/store/kqj20f4l8d4a9d63lj8zm7dhrm3hq1z3-hscolour-1.25
  /nix/store/g2lakh6y8rcv9hh2mslld6p9fca1xbq7-isl-0.20
  /nix/store/9m1bfv4qbxcwx8snkffxpnk3glbaf0x9-json-c-0.18
  /nix/store/sv2j8x1n1hn3wp7snjygmcl3hfa6r7pf-keyutils-1.6.3-lib
  /nix/store/m6c6mzcdzvlds090mjhzvqs25h1s75gh-krb5-1.22.1-lib
  /nix/store/9kf1rh7wqqi49y4m27q7fp3spji3a8dp-libarchive-3.8.4-lib
  /nix/store/rdpjcrbyvr50lwls8ka7zb30vy13npva-libedit-20251016-3.1
  /nix/store/9wfls6kxfzmcydcq6c28z6l75fvmw83x-libedit-20251016-3.1-dev
  /nix/store/y3q8v8j886qvx1hjqwh03zx8z9biq75k-libevent-2.1.12
  /nix/store/c86nvwib4x4w4lkd3qw2aw40a354b6yd-libffi-3.5.2
  /nix/store/f92cfg0jqfyxg44hp346gy1bwyknwxpj-libffi-3.5.2-dev
  /nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8
  /nix/store/4lw4fxqxxfvnab7k4fdxxf3avgs484kw-libmicrohttpd-1.0.2
  /nix/store/5lm3knvzk8xci9f6xn6v6agwzhw3vckc-libmpc-1.3.1
  /nix/store/b38hlmjbl9kalssgghh2m0zxngjymi31-libpsl-0.21.5
  /nix/store/g9h09q6k6nwgr8nddl08xdvg4p6iin3i-libssh2-1.11.1
  /nix/store/bj1fd343xmkrcnz3mwpb0fjmp7kd74rw-libtasn1-4.20.0
  /nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1
  /nix/store/y5av5xgrhd4ncj629x6nlfj02acn0h54-libuv-1.51.0
  /nix/store/vlrgb22q1gv589qd087f1g5n3h9bahwz-libxml2-2.15.1
  /nix/store/v2292ihy25gkfkfsc06z4aj1lfsv3wyy-libz-1.2.8.2025.03.07
  /nix/store/lfxk70pvy4b85qiwpk5yfcw9bxrd4hb7-libz-1.2.8.2025.03.07-dev
  /nix/store/7iwv8dcgsjmkrnn752hnfdxh3f7wahmd-linux-headers-6.16.7
  /nix/store/m3954qff15v7z1l6lpyqf8v2h47c7hv2-mailcap-2.1.54
  /nix/store/n19a2dj3rj2f1jfysakq6qrzjlidx3jf-make-shell-wrapper-hook
  /nix/store/yx5db71z3x2nd7sr0v6y5az65z2h7kx7-memfd-1.0.1.3.tar.gz
  /nix/store/cwnb9q1xpw5rzss11pwjlz65jpl6m41d-mpdecimal-4.0.1
  /nix/store/2pk46ak49mz2fi7wj2xzbf391dg2i5bf-mpfr-4.2.2
  /nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5
  /nix/store/hcjy3bl88bqv1h5w6cpm7f9ffd5d9myj-ncurses-6.5-dev
  /nix/store/3b6pgapxkwlchgz532qd5dyrqq5jwj9w-ncurses-6.5-man
  /nix/store/8z0ww3b686cgn5pr7c4wx25fnqcgfvz6-nettle-3.10.2
  /nix/store/p1kk43gcgrrhhz58nkpy84hjrjgwdg7a-nghttp2-1.67.1-lib
  /nix/store/b506k5g7g91zxzzhd7kcq1fhyh93nzn0-nghttp3-1.12.0
  /nix/store/a5lq0gs8rh2crrfdgji2a41287kanxik-ngtcp2-1.17.0
  /nix/store/gllry7rx4yrx76ajx25k3ap4pd5i57fy-nss-cacert-3.117
  /nix/store/n8f6dc226f3z0yz8b7yh2ksi5gx70mha-numactl-2.0.18
  /nix/store/m90s9w4nibi3n18z741fs4khn69wb549-numactl-2.0.18-dev
  /nix/store/2p91cylbmdv4si5j818pnsg6qcbgin72-openssl-3.6.0
  /nix/store/brbah71fwzv8lw32x2fi5rwqkv3d4d88-p11-kit-0.25.10
  /nix/store/mv1hg02434l28cf4vwg4qbrz2h967ms8-patch-2.8
  /nix/store/axrdk0z4gwqv9kpql2lgqq42l37m3yd1-patchelf-0.15.2
  /nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46
  /nix/store/02ks2chg9q0yw4sfzrpns2jmrv1cakvi-pcre2-10.46-bin
  /nix/store/h0had6ah5ka1wahx34nxdzylghz53lpl-pcre2-10.46-dev
  /nix/store/81cd3pck3chqgancpb90vf63d5njr1w9-publicsuffix-list-0-unstable-2025-10-08
  /nix/store/mpvzc3viv9yg59yjcy6jkknjmz5mx85k-pypa-build-hook.sh
  /nix/store/dnf6wipjxfxfil58ng3qj5dq6pqsvpl4-pypa-install-hook
  /nix/store/79n9mp7rap86n9s2nsc2750sqkm4wpmh-pytest-check-hook
  /nix/store/f53fm4d2sqy1jlwzj2kwlg5sdim06psz-python-catch-conflicts-hook
  /nix/store/pmp3fwvf49khrpm7myb0wwrbj7q0j2vq-python-imports-check-hook.sh
  /nix/store/ydkssxiq9rbzfyw60dlrxilzfz85y7h2-python-namespaces-hook.sh
  /nix/store/8hz6mrjj90c7silgp6n22gfhvrp3y8ma-python-output-dist-hook
  /nix/store/11grysxlljgnwb4g9ks3hy4qzxql6apy-python-remove-bin-bytecode-hook
  /nix/store/wrlh8n28mgclsl74njaw5q3nfgyl8yvm-python-remove-tests-dir-hook
  /nix/store/shwmgfqcxwm05x9zzxkj9kjss6ai1ddq-python-runtime-deps-check-hook.sh
  /nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11
  /nix/store/xl596knhwvyn7p2pphrwcgl4y5lyysl8-python3.13-build-1.3.0
  /nix/store/nk3xh46ardliccm3w2sq3k10pga2znyq-python3.13-certifi-2025.07.14
  /nix/store/2s116b4hvb2yn8fjafnq0cdrxbrdr2ql-python3.13-cffi-2.0.0
  /nix/store/9125mj218kpx6yavnxfy02lkg2dznddc-python3.13-charset-normalizer-3.4.3
  /nix/store/7l7vz1smg12ks3s3jwjag5m6qf3vim7j-python3.13-cmake-4.1.2
  /nix/store/r47apcgkw31rxmr02igzl3cl7qga6zfd-python3.13-cryptography-46.0.2
  /nix/store/wlr38p6b7nd7s3rknsxly0xy54v1r4cn-python3.13-cython-3.1.4
  /nix/store/af93wwfz2hdw6anmlfg3xsnsjh6hgpdv-python3.13-ddt-1.7.2
  /nix/store/brg8phhsd08xhzn6l0g0zms1458iv9ss-python3.13-distro-1.9.0
  /nix/store/0hzyw1z7m72lh64sqlp1a3ldchg0dq0y-python3.13-docutils-0.21.2
  /nix/store/v83ak6bx8hdcbcp4szafh277iiyaz274-python3.13-gitdb-4.0.12
  /nix/store/2s7n1cv9p9cbb4kqmmvm87rki6rbvpx8-python3.13-gitpython-3.1.45
  /nix/store/nfsvxflffz9jylz9v4jkvdgda7hs86ra-python3.13-id-1.5.0
  /nix/store/b8xwwa4ap3nrfg4mxpkq7vnnxxsdwybk-python3.13-idna-3.11
  /nix/store/wiqygrycrmxspiyhvm4qygrpzj4mmf6d-python3.13-iniconfig-2.1.0
  /nix/store/44lmrwr4d5ps81s0zs22yk91pmvjzfv5-python3.13-installer-0.7.0
  /nix/store/89ar5z64vw9xs04c5cxwqd6hza0a50bf-python3.13-jaraco-classes-3.4.0
  /nix/store/3p8az3mfw46lmrz2hg2qrr7sm073m63i-python3.13-jaraco-context-6.0.1
  /nix/store/31zjm66fhxgsl1k3bb0j42z050kp73w2-python3.13-jaraco-functools-4.2.1
  /nix/store/vhyl239wgbwmqxv2b146qmsqsxx6xmcq-python3.13-jeepney-0.9
  /nix/store/b7d1ml7bwcpca06g34x2drviwn7ljry2-python3.13-keyring-25.6.0
  /nix/store/2pcrj9fw0g06lbbdi2z2nkki30qrnc1i-python3.13-markdown-it-py-3.0.0
  /nix/store/ckkkybl93fazg2gg14wc3181d90ydigl-python3.13-mdurl-0.1.2
  /nix/store/98ylgia2x1x0hfh2w25y25pwdb55f49z-python3.13-more-itertools-10.7.0
  /nix/store/l59fchdqr4ga00k14jf51vpj1wv5z2p6-python3.13-nh3-0.2.21
  /nix/store/dr1cmb6xlzgcankkp7xmkpqv2y41nhyk-python3.13-packaging-25.0
  /nix/store/c5hnw99ri138j518wfavmsp3drlm0gac-python3.13-pkginfo-1.12.1.2
  /nix/store/ar5ghfqnc5b4vaj84cd7zyagyf7s54d2-python3.13-pluggy-1.6.0
  /nix/store/fiwkvd6nc75b2ry3r117y14zn790dmsi-python3.13-pycparser-2.23
  /nix/store/qn8wlrblbbjgx3rygwmh4yq47vwcq9gj-python3.13-pygments-2.19.2
  /nix/store/grrpikciv28k6cvyck2m72d4apsn4rsj-python3.13-pyproject-hooks-1.2.0
  /nix/store/5jzaz6kvqsfbz0p0578lif2qyn6qacyw-python3.13-pytest-8.4.2
  /nix/store/ngy9l90c7vvhrklk4gl9kd0v89jzhp46-python3.13-readme-renderer-44.0
  /nix/store/7x0g2qfd1652r94fzyg9l9a5y59m5pcm-python3.13-requests-2.32.5
  /nix/store/9qzycacxbcdv35501s7ap6in9ch4qc9s-python3.13-requests-toolbelt-1.0.0
  /nix/store/vjriwc16vchnbk7s9vb96vdsrxrvsbs8-python3.13-rfc3986-2.0.0
  /nix/store/q3qqfmabkfgh5n6zmrv721vqg6p73b56-python3.13-rich-14.1.0
  /nix/store/5cbjdznjpzlgfl5qq9zi0imq556xxp5g-python3.13-scikit-build-0.18.1
  /nix/store/vvylh1linqbhh5y7219bfk6m8fak0b11-python3.13-secretstorage-3.3.3
  /nix/store/4zq5c5vc9l13ckv4n078fb09skldcmlp-python3.13-setuptools-80.9.0
  /nix/store/hbwgpp7vr1f97fyn6liw9qv0147kff81-python3.13-six-1.17.0
  /nix/store/x9rjsd2j0dain58wflpxngqhja8iqjkm-python3.13-smmap-6.0.0
  /nix/store/w3lrc7fhxc93bc9ds60i6223rv0acgy2-python3.13-twine-6.1.0
  /nix/store/i1r74a8g2jhvm11z2q0y8lm8mgv77hwx-python3.13-urllib3-2.5.0
  /nix/store/k0c0sf054hacx5i48zchcn065w16rf72-python3.13-wheel-0.46.1
  /nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1
  /nix/store/fm1ik9zy2yjibkvfysdq7drlm9ii6ki0-readline-8.3p1-dev
  /nix/store/bi97sakxg80hb49k50dvv8dq7zdhis4c-remove-references-to
  /nix/store/51300dx6g42xfyhn4sgdybc53k21hndm-rhash-1.4.4
  /nix/store/p6nywinxl7sscmb9g39qppqqzmq9l2yg-setup-debug-info-dirs-hook
  /nix/store/a891636cj6wbxcs689q1q05mbl9bd0rd-source
  /nix/store/8bh8g107igzm703ib6vhslnagm1j47km-sqlite-3.50.4
  /nix/store/3jhc9z1kfs7pvkvgfgqqdprmd5fns0y4-stdenv-linux
  /nix/store/45wimpzmh2rkgagv1r42q9v73cpdfr58-stdenv-linux
  /nix/store/xh1ff9c9c0yv1wxrwa5gnfp092yagh7v-tzdata-2025b
  /nix/store/qfcrlcmjanvjkmv8lfy9zhx80hsf7q1q-unbound-1.24.2-lib
  /nix/store/wy55v0yk13h90gcv0fffrisks128ziz1-update-autotools-gnu-config-scripts-hook
  /nix/store/hdy5qs834h84dhb85hxjss6mgqjjbx11-util-linux-minimal-2.41.3-lib
  /nix/store/r68srv3b6vp0vgpa82j42i7222yvlp4i-wrap-python-hook
  /nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc
  /nix/store/hd4ff821999qr8iazn8fb42y0zzaarfp-xz-5.8.1
  /nix/store/gq3243j1d8y6qgpcrgbbb0vxkbxzs0ix-xz-5.8.1-bin
  /nix/store/nymigg679qmp97i3gilldx27p3ylfqy9-zlib-1.3.1
  /nix/store/vghmj3qz3jl97blhbpmsqn2j6vslb82p-zlib-ng-2.2.5
  /nix/store/fh6cy6kbmm2f9g2ghd5kqjk74blynvmf-zstd-1.5.7
copying path '/nix/store/8hz6mrjj90c7silgp6n22gfhvrp3y8ma-python-output-dist-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/11grysxlljgnwb4g9ks3hy4qzxql6apy-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wrlh8n28mgclsl74njaw5q3nfgyl8yvm-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/a891636cj6wbxcs689q1q05mbl9bd0rd-source' from 'https://cache.nixos.org'...
copying path '/nix/store/s5vvgdzg25g869ignf0b8kijxmcwpwgm-bz2-1.0.1.2-data' from 'https://cache.nixos.org'...
copying path '/nix/store/m3954qff15v7z1l6lpyqf8v2h47c7hv2-mailcap-2.1.54' from 'https://cache.nixos.org'...
copying path '/nix/store/xh1ff9c9c0yv1wxrwa5gnfp092yagh7v-tzdata-2025b' from 'https://cache.nixos.org'...
copying path '/nix/store/s90dx4anzn7vkmzl28hx60x7yzg305ys-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/n600a20z97mhhdnry40lp47nmnv16py5-gcc-14.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/yhwnzyhfqd9ficmxmbbryp2s8ymkzmdf-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/3b6pgapxkwlchgz532qd5dyrqq5jwj9w-ncurses-6.5-man' from 'https://cache.nixos.org'...
copying path '/nix/store/gllry7rx4yrx76ajx25k3ap4pd5i57fy-nss-cacert-3.117' from 'https://cache.nixos.org'...
copying path '/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7iwv8dcgsjmkrnn752hnfdxh3f7wahmd-linux-headers-6.16.7' from 'https://cache.nixos.org'...
copying path '/nix/store/p6nywinxl7sscmb9g39qppqqzmq9l2yg-setup-debug-info-dirs-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/fslw9s2458hz0wrj22p3gghsirz5nh40-dns-root-data-2025-04-14' from 'https://cache.nixos.org'...
copying path '/nix/store/64zw8gswdqli6d5jcklisic0f3xgjjdd-glibc-locales-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/yx5db71z3x2nd7sr0v6y5az65z2h7kx7-memfd-1.0.1.3.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/81cd3pck3chqgancpb90vf63d5njr1w9-publicsuffix-list-0-unstable-2025-10-08' from 'https://cache.nixos.org'...
copying path '/nix/store/wy55v0yk13h90gcv0fffrisks128ziz1-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/nzc8kr9n8n7q5vhy21zd7h75pxc13xnj-attr-2.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3' from 'https://cache.nixos.org'...
copying path '/nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/p0ib2l9pmw272c9lhyljix1r5b5a9w4v-ed-1.22.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vk4w39782jfqmxb1nzrgmvh8zwf7ba32-editline-1.17.1-unstable-2025-05-24' from 'https://cache.nixos.org'...
copying path '/nix/store/zhgf7y30am36zsc3kpr756v18jp3lwf0-brotli-1.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/h3ym1djd09qj69rp1856j1wkm11s7sis-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/8hsj833zsm1bxhg49kykya3gn6gpp8jg-expat-2.7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/gh0ijwnyv6csn59yars8z8kxbnd31y8f-gawk-5.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gnpwfj9gpk8ll7dhf65a6r5gjbs4qbap-gcc-14.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ijmp8r14ivvzk5r95lwx49bbv089003g-glibc-2.40-66-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/znzrrwird7n8vkapi0rp4acv27j3ky01-gdbm-1.26-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dj87i8i44mg001c2fnsd3968gc95j3bg-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rm3yhwgahfrmshmcrv6cr28x4rz7881s-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/bw02qy5hlr6a12p5f2apkk79204n20yh-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9m1bfv4qbxcwx8snkffxpnk3glbaf0x9-json-c-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/1m2538ssahl82arv04ix6pb2slwvr9c8-acl-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sv2j8x1n1hn3wp7snjygmcl3hfa6r7pf-keyutils-1.6.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2xq4b1wjl6yklsqs86mf95lg9j8mbxvl-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/y3q8v8j886qvx1hjqwh03zx8z9biq75k-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/11j6fqzk02q0gwiiirhyiwfi3k5z9m11-editline-1.17.1-unstable-2025-05-24-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c86nvwib4x4w4lkd3qw2aw40a354b6yd-libffi-3.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b38hlmjbl9kalssgghh2m0zxngjymi31-libpsl-0.21.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bj1fd343xmkrcnz3mwpb0fjmp7kd74rw-libtasn1-4.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y5av5xgrhd4ncj629x6nlfj02acn0h54-libuv-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0hq8fc3ihp7clficpl72lxybfb23qvfc-gzip-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/vlrgb22q1gv589qd087f1g5n3h9bahwz-libxml2-2.15.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g2lakh6y8rcv9hh2mslld6p9fca1xbq7-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/v2292ihy25gkfkfsc06z4aj1lfsv3wyy-libz-1.2.8.2025.03.07' from 'https://cache.nixos.org'...
copying path '/nix/store/azs24y9ddb7h5q2ar8bxjhdghaxjxkms-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l5ibq1yp8m7jibzgqbmpc46hkcnvv8fq-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/n19a2dj3rj2f1jfysakq6qrzjlidx3jf-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f92cfg0jqfyxg44hp346gy1bwyknwxpj-libffi-3.5.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cwnb9q1xpw5rzss11pwjlz65jpl6m41d-mpdecimal-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2pk46ak49mz2fi7wj2xzbf391dg2i5bf-mpfr-4.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/k1dm6p29kx4x6zrirfq0cyngixl4q20n-glibc-2.40-66-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/p1kk43gcgrrhhz58nkpy84hjrjgwdg7a-nghttp2-1.67.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lfxk70pvy4b85qiwpk5yfcw9bxrd4hb7-libz-1.2.8.2025.03.07-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b506k5g7g91zxzzhd7kcq1fhyh93nzn0-nghttp3-1.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2p91cylbmdv4si5j818pnsg6qcbgin72-openssl-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/brbah71fwzv8lw32x2fi5rwqkv3d4d88-p11-kit-0.25.10' from 'https://cache.nixos.org'...
copying path '/nix/store/mv1hg02434l28cf4vwg4qbrz2h967ms8-patch-2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46' from 'https://cache.nixos.org'...
copying path '/nix/store/bi97sakxg80hb49k50dvv8dq7zdhis4c-remove-references-to' from 'https://cache.nixos.org'...
copying path '/nix/store/1cjh3hx47dms7pakjc762brbgi53adjr-gettext-0.25.1' from 'https://cache.nixos.org'...
copying path '/nix/store/64smirwq99rm5pha7jadx23gixxg53hr-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z658zzyxfc8106bjl5svssvsjvk513yj-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n8f6dc226f3z0yz8b7yh2ksi5gx70mha-numactl-2.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/axrdk0z4gwqv9kpql2lgqq42l37m3yd1-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/51300dx6g42xfyhn4sgdybc53k21hndm-rhash-1.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/hdy5qs834h84dhb85hxjss6mgqjjbx11-util-linux-minimal-2.41.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hd4ff821999qr8iazn8fb42y0zzaarfp-xz-5.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5lm3knvzk8xci9f6xn6v6agwzhw3vckc-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nymigg679qmp97i3gilldx27p3ylfqy9-zlib-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vghmj3qz3jl97blhbpmsqn2j6vslb82p-zlib-ng-2.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fh6cy6kbmm2f9g2ghd5kqjk74blynvmf-zstd-1.5.7' from 'https://cache.nixos.org'...
copying path '/nix/store/m90s9w4nibi3n18z741fs4khn69wb549-numactl-2.0.18-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m6c6mzcdzvlds090mjhzvqs25h1s75gh-krb5-1.22.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/a5lq0gs8rh2crrfdgji2a41287kanxik-ngtcp2-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8' from 'https://cache.nixos.org'...
copying path '/nix/store/b29d2ccbr6qycgkc4nl7zg2w7kfg31l5-binutils-2.44-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/30k6wlj854gb3rw7ny2rj3fixn8xrx6p-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/6farzprpiv1y9c10pj4bq9jf9lg8jm0m-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rdpjcrbyvr50lwls8ka7zb30vy13npva-libedit-20251016-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g9h09q6k6nwgr8nddl08xdvg4p6iin3i-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hcjy3bl88bqv1h5w6cpm7f9ffd5d9myj-ncurses-6.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8z0ww3b686cgn5pr7c4wx25fnqcgfvz6-nettle-3.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/m1k4nxs8r0fl0pjxqp5n37vxgms7gdlb-gcc-14.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/02ks2chg9q0yw4sfzrpns2jmrv1cakvi-pcre2-10.46-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1' from 'https://cache.nixos.org'...
copying path '/nix/store/8bh8g107igzm703ib6vhslnagm1j47km-sqlite-3.50.4' from 'https://cache.nixos.org'...
copying path '/nix/store/gq3243j1d8y6qgpcrgbbb0vxkbxzs0ix-xz-5.8.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9kf1rh7wqqi49y4m27q7fp3spji3a8dp-libarchive-3.8.4-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7ylvy12ylwy8wxya9i2ly8qkhiz7173r-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/6hcyzg88adcz37hn5pslwb06ck6pnq07-findutils-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9wfls6kxfzmcydcq6c28z6l75fvmw83x-libedit-20251016-3.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v9zpzmigqkcjrw1jpf0zjc49y47cm55s-binutils-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/04bghfs59kkdk1fcxfhbyjxvdmc4lb5i-curl-8.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p7armmn3dmsbjk0wap587d9y58yc7v08-curl-8.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h0had6ah5ka1wahx34nxdzylghz53lpl-pcre2-10.46-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qfcrlcmjanvjkmv8lfy9zhx80hsf7q1q-unbound-1.24.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f43k3lffqlz3n864inxz8zf28jvks1q6-bash-interactive-5.3p3' from 'https://cache.nixos.org'...
copying path '/nix/store/fm1ik9zy2yjibkvfysdq7drlm9ii6ki0-readline-8.3p1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11' from 'https://cache.nixos.org'...
copying path '/nix/store/xl89cjk26jwd78ga8sffdgp2f5mcav83-ensure-newer-sources-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ydkssxiq9rbzfyw60dlrxilzfz85y7h2-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/3jhc9z1kfs7pvkvgfgqqdprmd5fns0y4-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/v6v4r40nfy7inyr36yckidhi6ngh0k6p-elfutils-0.194' from 'https://cache.nixos.org'...
copying path '/nix/store/g35r73rnpfxq5alf7jlyibl4j5lf222y-cmake-4.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/z0hrn94xmiy2pag3p2yl4a23d6q6jqz3-gnutls-3.8.11' from 'https://cache.nixos.org'...
building '/nix/store/5v96sg79f576s96ay13q19adin2ds3b1-haskell-generic-builder-test-wrapper.sh.drv'...
copying path '/nix/store/y2lkwk8cf026z1kwy6plnnqlx60cb6sb-ghc-9.10.3-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/2lalvc104lladjsl0iwbc8592w0p8c7j-git-minimal-2.51.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kqj20f4l8d4a9d63lj8zm7dhrm3hq1z3-hscolour-1.25' from 'https://cache.nixos.org'...
copying path '/nix/store/4lw4fxqxxfvnab7k4fdxxf3avgs484kw-libmicrohttpd-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4dh4138m8gbp56kh63j2pwgsfhf5l8v7-binutils-wrapper-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/5vmfna48xckizi68nylc22wxilgmd3wx-elfutils-0.194-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6qi48rzqadr9fxz1zj51mclp5iivvkrd-elfutils-0.194-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f53fm4d2sqy1jlwzj2kwlg5sdim06psz-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pmp3fwvf49khrpm7myb0wwrbj7q0j2vq-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/nk3xh46ardliccm3w2sq3k10pga2znyq-python3.13-certifi-2025.07.14' from 'https://cache.nixos.org'...
copying path '/nix/store/9125mj218kpx6yavnxfy02lkg2dznddc-python3.13-charset-normalizer-3.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7l7vz1smg12ks3s3jwjag5m6qf3vim7j-python3.13-cmake-4.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wlr38p6b7nd7s3rknsxly0xy54v1r4cn-python3.13-cython-3.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/af93wwfz2hdw6anmlfg3xsnsjh6hgpdv-python3.13-ddt-1.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/brg8phhsd08xhzn6l0g0zms1458iv9ss-python3.13-distro-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b8xwwa4ap3nrfg4mxpkq7vnnxxsdwybk-python3.13-idna-3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/wiqygrycrmxspiyhvm4qygrpzj4mmf6d-python3.13-iniconfig-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/44lmrwr4d5ps81s0zs22yk91pmvjzfv5-python3.13-installer-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0hzyw1z7m72lh64sqlp1a3ldchg0dq0y-python3.13-docutils-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vhyl239wgbwmqxv2b146qmsqsxx6xmcq-python3.13-jeepney-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/3p8az3mfw46lmrz2hg2qrr7sm073m63i-python3.13-jaraco-context-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ckkkybl93fazg2gg14wc3181d90ydigl-python3.13-mdurl-0.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l59fchdqr4ga00k14jf51vpj1wv5z2p6-python3.13-nh3-0.2.21' from 'https://cache.nixos.org'...
copying path '/nix/store/dr1cmb6xlzgcankkp7xmkpqv2y41nhyk-python3.13-packaging-25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c5hnw99ri138j518wfavmsp3drlm0gac-python3.13-pkginfo-1.12.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ar5ghfqnc5b4vaj84cd7zyagyf7s54d2-python3.13-pluggy-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fiwkvd6nc75b2ry3r117y14zn790dmsi-python3.13-pycparser-2.23' from 'https://cache.nixos.org'...
copying path '/nix/store/qn8wlrblbbjgx3rygwmh4yq47vwcq9gj-python3.13-pygments-2.19.2' from 'https://cache.nixos.org'...
copying path '/nix/store/grrpikciv28k6cvyck2m72d4apsn4rsj-python3.13-pyproject-hooks-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vjriwc16vchnbk7s9vb96vdsrxrvsbs8-python3.13-rfc3986-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4zq5c5vc9l13ckv4n078fb09skldcmlp-python3.13-setuptools-80.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hbwgpp7vr1f97fyn6liw9qv0147kff81-python3.13-six-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x9rjsd2j0dain58wflpxngqhja8iqjkm-python3.13-smmap-6.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2pcrj9fw0g06lbbdi2z2nkki30qrnc1i-python3.13-markdown-it-py-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dnf6wipjxfxfil58ng3qj5dq6pqsvpl4-pypa-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/i1r74a8g2jhvm11z2q0y8lm8mgv77hwx-python3.13-urllib3-2.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k0c0sf054hacx5i48zchcn065w16rf72-python3.13-wheel-0.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r68srv3b6vp0vgpa82j42i7222yvlp4i-wrap-python-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/98ylgia2x1x0hfh2w25y25pwdb55f49z-python3.13-more-itertools-10.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/shwmgfqcxwm05x9zzxkj9kjss6ai1ddq-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xl596knhwvyn7p2pphrwcgl4y5lyysl8-python3.13-build-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v83ak6bx8hdcbcp4szafh277iiyaz274-python3.13-gitdb-4.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/2s116b4hvb2yn8fjafnq0cdrxbrdr2ql-python3.13-cffi-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7x0g2qfd1652r94fzyg9l9a5y59m5pcm-python3.13-requests-2.32.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mpvzc3viv9yg59yjcy6jkknjmz5mx85k-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5jzaz6kvqsfbz0p0578lif2qyn6qacyw-python3.13-pytest-8.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ngy9l90c7vvhrklk4gl9kd0v89jzhp46-python3.13-readme-renderer-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q3qqfmabkfgh5n6zmrv721vqg6p73b56-python3.13-rich-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/89ar5z64vw9xs04c5cxwqd6hza0a50bf-python3.13-jaraco-classes-3.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/31zjm66fhxgsl1k3bb0j42z050kp73w2-python3.13-jaraco-functools-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2s7n1cv9p9cbb4kqmmvm87rki6rbvpx8-python3.13-gitpython-3.1.45' from 'https://cache.nixos.org'...
copying path '/nix/store/r47apcgkw31rxmr02igzl3cl7qga6zfd-python3.13-cryptography-46.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/45wimpzmh2rkgagv1r42q9v73cpdfr58-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/5cbjdznjpzlgfl5qq9zi0imq556xxp5g-python3.13-scikit-build-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nfsvxflffz9jylz9v4jkvdgda7hs86ra-python3.13-id-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9qzycacxbcdv35501s7ap6in9ch4qc9s-python3.13-requests-toolbelt-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/79n9mp7rap86n9s2nsc2750sqkm4wpmh-pytest-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vvylh1linqbhh5y7219bfk6m8fak0b11-python3.13-secretstorage-3.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/b7d1ml7bwcpca06g34x2drviwn7ljry2-python3.13-keyring-25.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w3lrc7fhxc93bc9ds60i6223rv0acgy2-python3.13-twine-6.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/znfiy8rr79xyfchc0q7l6sbb78vr50x3-bz2-1.0.1.2-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/dvxlv5gyy34bqi10nzi9a7i99vbv7yiq-ghc-9.10.3' from 'https://cache.nixos.org'...
copying path '/nix/store/z0hhjzf9ir3rv7prain6aljl1h9krf6d-bz2-1.0.1.2' from 'https://cache.nixos.org'...
building '/nix/store/gnhm1frsdb5s6c9naaf5i3h1agfn3r9y-memfd-1.0.1.3.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/dvxlv5gyy34bqi10nzi9a7i99vbv7yiq-ghc-9.10.3.
Running phase: unpackPhase
unpacking source archive /nix/store/yx5db71z3x2nd7sr0v6y5az65z2h7kx7-memfd-1.0.1.3.tar.gz
source root is memfd-1.0.1.3
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "memfd-1.0.1.3/readme.md"
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-2-4010978819/tmp.tqRi1mzQ2J/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-2-4010978819/tmp.tqRi1mzQ2J/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/h0j6499p5nrhxrgwlc5w49bh208rgywj-memfd-1.0.1.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/23h0aaksgpyj5xl8bl977qncpdmqlhyd-memfd-1.0.1.3-doc/share/doc/memfd-1.0.1.3 --with-gcc=gcc --package-db=/nix/var/nix/builds/nix-2-4010978819/tmp.tqRi1mzQ2J/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib --extra-lib-dirs=/nix/store/c86nvwib4x4w4lkd3qw2aw40a354b6yd-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/v6v4r40nfy7inyr36yckidhi6ngh0k6p-elfutils-0.194/lib --extra-lib-dirs=/nix/store/z658zzyxfc8106bjl5svssvsjvk513yj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/n8f6dc226f3z0yz8b7yh2ksi5gx70mha-numactl-2.0.18/lib
Using Parsec parser
Configuring memfd-1.0.1.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base >=4.14 && <4.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-b0a1:Distribution.Simple.Configure

error: Cannot build '/nix/store/gnhm1frsdb5s6c9naaf5i3h1agfn3r9y-memfd-1.0.1.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/23h0aaksgpyj5xl8bl977qncpdmqlhyd-memfd-1.0.1.3-doc
         /nix/store/h0j6499p5nrhxrgwlc5w49bh208rgywj-memfd-1.0.1.3
error: Cannot build '/nix/store/xvwv4p2q2233dnyxysapppgdzqr5s77d-python3.13-pcre2-py-0.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pywcklmz6n2zp841av0h6pzjdy7aqd2g-python3.13-pcre2-py-0.5.2-dist
         /nix/store/xhbkf56qw7xp7g33hc955a4p964gb5wm-python3.13-pcre2-py-0.5.2
error: Build failed due to failed dependency
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20260130.63590ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/h8zcrjvwn0i1f6licsd41gb4brljiif7-source`

### Notify maintainers

@Tochiaha

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486413
