From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 20:08:40 +0000
Message-ID: <569476.c5960619276@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#issuecomment-5960619276
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the requested cosmetic change and restored accidentally deleted lines.
To build it locally for musl, disabling `sqlite` tests without touching files, I do the following:
```Nix
nix-build . \
  -A pkgsMusl.gitMinimal \
  --arg overlays '[
    (final: prev: {
      sqlite = prev.sqlite.overrideAttrs {
        doCheck = false;
      };
    })
  ]'
  ```
  Also, the previous sizes I got from `nix-tree` outputs. Not sure how it calculates compared to `nix path-info` that would explain the size difference, but I include the comparison here nonetheless. By these metrics, the closure size gets halved.

glibc (but also musl pre-change)
```Nix
nix path-info -rSh ./result
/nix/store/ficwc08a9q1rigvr4jv9l3xsvmx3yfqn-xgcc-16.2.0-libgcc                     	 150.2 KiB
/nix/store/d3xvwgga6f7mchrbvc77g3gap2yw1pd4-libunistring-1.4.2                     	   2.0 MiB
/nix/store/gxljc46qyjqzvhrnf5wk5ypyg73qv84n-libidn2-2.3.8                          	   2.4 MiB
/nix/store/hx9wvdx2l59iahwf9nmrx7rwkm6cymgs-glibc-2.44-25                          	  47.3 MiB
/nix/store/2jk00rxplr3qjmjl2q46l7izbf8gxcs6-gnused-4.10                            	  48.0 MiB
/nix/store/2s0fgkjxiy4lh5w3iy8pjld2h3b88kza-zlib-ng-2.3.3                          	  47.5 MiB
/nix/store/2yvsxc147p0zgmb0fz701svp4ss7m3am-nghttp3-1.17.0                         	  47.5 MiB
/nix/store/bylbi6s4mq0gxrw4fwawbhw3ffzhpllf-gcc-16.2.0-libgcc                      	 150.4 KiB
/nix/store/na9inwswsrgxxqpqrz3ms78qn7pyxg44-gcc-16.2.0-lib                         	  57.1 MiB
/nix/store/37pj113a0sm14a3c8mymvfrm6msfcy82-zstd-1.5.7                             	  58.3 MiB
/nix/store/5l2pjvrbxby6yrl2k3g07sp28j2bxrzv-ncurses-6.6                            	  51.4 MiB
/nix/store/4av0n5zs4n8vk5allf6s4lig68crwl92-readline-8.3p3                         	  51.9 MiB
/nix/store/6bl951wf1sykz4ldf34v3mqykc7dw5db-keyutils-1.6.3-lib                     	  47.4 MiB
/nix/store/6pv315yv0ccxd5h26zhj0i6mgn7q3brj-nghttp2-1.70.0-lib                     	  47.5 MiB
/nix/store/75w7w1lclaylyr85sg8865hwsanvhz2h-attr-2.6.0                             	  47.4 MiB
/nix/store/7d907izyink96xhqazkbw4wicvgkm76c-zlib-1.3.2                             	  47.4 MiB
/nix/store/rcdkdkync4pgcdk38sxd6q7mkahp2861-pcre2-10.48                            	  49.2 MiB
/nix/store/82643wb56lminz3a4b6gk92d2g4ydwks-gnugrep-3.12                           	  50.1 MiB
/nix/store/mwhkh9l5j5z6mkk83k22rjhx6lxgqh85-bash-5.3p15                            	  51.1 MiB
/nix/store/8aimx510wyy0rzy7mllcjad5299jd17a-gettext-1.0                            	  85.8 MiB <---
/nix/store/db07pw9avlwysb3v68cfp9cijg2mmfns-openssl-3.5.8                          	  56.1 MiB
/nix/store/cj6f94005924dcq8says7xgrmydfwzif-ngtcp2-1.23.0                          	  56.6 MiB
/nix/store/d5ysi0fjqfajxn4frhsrhannm5p93kjj-libssh2-1.11.1                         	  56.5 MiB
/nix/store/gg00qwxck8ddxr98x2yizdsw8m540p42-brotli-1.2.0-lib                       	  48.4 MiB
/nix/store/nw0d09yavkym519xh5cyizds4wihanvm-publicsuffix-list-0-unstable-2026-09-02	 330.4 KiB
/nix/store/ibj9znh6k4nz4641yrfcgz9h1b27i7xr-libpsl-0.21.5                          	  47.8 MiB
/nix/store/kivcwv9nzmjpjq5qdaq7xd836cq34p22-krb5-1.22.2-lib                        	  59.4 MiB
/nix/store/d05khq8gbpqw7ykgnjg8qixqyfa1idj5-curl-8.22.0                            	  74.8 MiB
/nix/store/dbg80gl4h1ykn150lnslbs2jf8nb6sip-acl-2.4.0                              	  47.5 MiB
/nix/store/qn78wss6bq6rhdwba0j8dsgzi64prnwj-gmp-with-cxx-6.3.0                     	  57.8 MiB
/nix/store/dq1apsyiah48nmc4n45dpwc33k887hdn-coreutils-9.11                         	  59.7 MiB
/nix/store/n7yllvdnm8p1g85b1g0rfc9dicgs0rhp-expat-2.8.5                            	  47.6 MiB
/nix/store/wgxz9zr5a70v52nkqinbarf56f1c5jsi-bash-interactive-5.3p15                	  61.0 MiB
/nix/store/bmc7dn6jcspca374dpfdg06qil74q6yk-git-minimal-2.55.0                     	 177.0 MiB
```
musl post-change
```Nix
[jagerroni@necomac:~/nixpkgs-me]$ nix path-info -rSh ./result-musl
/nix/store/h6iv5w6pp7ipcdn1yym2124znn29m05k-musl-1.2.6                             	   3.9 MiB
/nix/store/1dhzi2wgx04l7bf6pajxi5gpri80f822-zlib-1.3.2                             	   4.0 MiB
/nix/store/1dqyqvmybvhcilxdv7qq1wn3dan32q6h-libunistring-1.4.2                     	   2.0 MiB
/nix/store/1sf7l609gs5r7smqxspcjyq1jig6bpi1-pcre2-10.48                            	   5.8 MiB
/nix/store/3rqqx58cy59vsnbbx4207plvlvy3dnsk-bash-5.3p15                            	   7.7 MiB
/nix/store/5gxh0clqr7w3sprdyjgp0rashvkr686m-openssl-3.5.8                          	  12.7 MiB
/nix/store/kdhxqxdb0szjmsiwbaz3a7nj9a8ysgj6-keyutils-1.6.3-lib                     	   4.0 MiB
/nix/store/6xjbb2wmvl4cpnd11l7bvmwlzmp9nrj2-krb5-1.22.2-lib                        	  16.0 MiB
/nix/store/aiv0dfiys2h42s4379vqzppxx9dv7q46-gcc-16.2.0-libgcc                      	 150.0 KiB
/nix/store/lch4ryqhwy1z7dx6jqwih8aamvf2qhk9-gcc-16.2.0-lib                         	   8.3 MiB
/nix/store/8h802m8lq427rja05yzjswmki8rphpy2-gmp-with-cxx-6.3.0                     	   9.0 MiB
/nix/store/9fxqqvmpzrki0j0blg9jm6f011pjl476-libssh2-1.11.1                         	  13.2 MiB
/nix/store/ah4a0ryw3i983xycjndkxyknsa8jsng5-brotli-1.2.0-lib                       	   4.9 MiB
/nix/store/wan03ckbp61c15ppmwm2bgz2bv24gc33-libidn2-2.3.8                          	   2.5 MiB
/nix/store/wvnp5qbpxklxhqvdfy39xmhzkispjrgx-publicsuffix-list-0-unstable-2026-09-02	 330.4 KiB
/nix/store/bmr57gfch7d9slf0nhl53bgmc0gmank5-libpsl-0.21.5                          	   6.9 MiB
/nix/store/cr6x4qad8q7dbazhy7bnw1ad4g34p5qj-ngtcp2-1.23.0                          	  13.2 MiB
/nix/store/g07kmbscyc54p5lbczbkdw10r5mz0dnk-ncurses-6.6                            	   7.9 MiB
/nix/store/gak7z3hwwa5a2p37hacp6zx9c3yikbk7-nghttp2-1.70.0-lib                     	   4.1 MiB
/nix/store/hn5w2a7ndn1330l65fgs1x2g3acg4ack-expat-2.8.5                            	   4.2 MiB
/nix/store/sp4c5r3crid5imdbdxp27iiymj65lhwl-zstd-1.5.7                             	   9.5 MiB
/nix/store/x1krjmrjidrri5vghmm5j6jzxvhv4sap-nghttp3-1.17.0                         	   4.1 MiB
/nix/store/i9syzvl9j4zk1hb6hr9jzygrdkfnl7ai-curl-8.22.0                            	  28.4 MiB
/nix/store/kx89fvlfvv4c893kvp33gq8qs1pjb2n6-readline-8.3p3                         	   8.5 MiB
/nix/store/nf0p3vfpinirivss3w5x7gzm0mzc036n-attr-2.6.0                             	   3.9 MiB
/nix/store/vwbb1prhh40dz5nb7mwhqn66c6n271fa-acl-2.4.0                              	   4.0 MiB
/nix/store/vh9nyljanc2zpy1jyavnqj3grm4a1vg4-coreutils-9.11                         	  10.9 MiB
/nix/store/vw6gz18ra22bicn24pzf6i8amk078gz5-gnused-4.10                            	   4.1 MiB
/nix/store/wf497lddpxz174l9wwyhawnlhdha78sv-bash-interactive-5.3p15                	  12.4 MiB
/nix/store/xq59s5faw6vmzrhmgmi0c7w5zv6jd080-zlib-ng-2.3.3                          	   4.1 MiB
/nix/store/yk839p9lm489n39fxrqvyyxwg9rif49b-gnugrep-3.12                           	   6.1 MiB
/nix/store/v97gcamqchsln1xrpvh10g0fgzwlhhr4-git-minimal-2.55.0                     	  86.9 MiB
```
