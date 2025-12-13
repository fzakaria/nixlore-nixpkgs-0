From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: use bash without readline
Date: Sat, 13 Dec 2025 05:26:14 +0000
Message-ID: <470300.r3574196234@nixpkgs.nixlore.dev>
In-Reply-To: <470300@nixpkgs.nixlore.dev>
References: <470300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470300#pullrequestreview-3574196234
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Before (1.6K script, 100M closure):

```console
$ cat (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs
#! /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9/bin'':'/':'}
PATH='/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin'':'/':'}
PATH='/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin'':'/':'}
PATH='/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin'':'/':'}
PATH='/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/bin'':'/':'}
PATH='/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5/bin'':'/':'}
PATH='/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export HOME='/homeless-shelter'
exec -a "$0" "/nix/store/2mdkbb2rq5azjdi1y33f23xr7r2n1zhr-nix-prefetch-darcs/bin/.nix-prefetch-darcs-wrapped"  "$@"
$ stat -c "%s" (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs | numfmt --to=iec
1.6K
$ nix path-info -rs (nix-build -A nix-prefetch-darcs) | awk '{sum+=$2} {printf "%s %s\n", $1, $2} END {printf "total %s\n", sum}'
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc 201848
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1 2078896
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8 368208
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66 30184344
/nix/store/12qcfbv6bgmxi1jd2dcddy25ijpcgj60-attr-2.5.2 92720
/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0 9278592
/nix/store/64q3424klqaq5bq409nrmjmiyrs04k2a-json-c-0.18 251040
/nix/store/27r2vkndmz7q6gni64l84j46igsz7km4-c-ares-1.34.5 282744
/nix/store/50b381c1c7h4ll8a40wqh3fcknwpnnck-ngtcp2-1.17.0 485000
/nix/store/h7rm00s43k24p73qw7wv1dw8iziqc054-keyutils-1.6.3-lib 42872
/nix/store/9z2jg63df52gd4nmbggjcw41cdi4m14p-krb5-1.22.1-lib 2855192
/nix/store/cn8ppsx5dns0n4naa4k5sc0siymg41vw-nghttp2-1.67.1-lib 218904
/nix/store/1rd1dikwmy9gnlk5911gf2wf5r8k9wdg-publicsuffix-list-0-unstable-2025-10-08 328504
/nix/store/d3fj7k3aya8slkgm72gn5izyvnlkgx73-libpsl-0.21.5 113504
/nix/store/ggxfzhsmd3m54fac5xph7kva38k44mc2-nghttp3-1.12.0 216560
/nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1 132264
/nix/store/jrczm01vajmmh23wrzbgk51plwn7lfsi-libssh2-1.11.1 333896
/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc 201848
/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib 9982176
/nix/store/s7vmxmhkq439cjb7ag9w198p6dk7kl0w-zstd-1.5.7 1214576
/nix/store/v8czfabwiry1aik0j3b4mqkqvn7vnxfi-brotli-1.1.0-lib 955928
/nix/store/8idis3j5l13c3x74jl8xly0k4qyk9mx6-curl-8.17.0 1102472
/nix/store/q5vlz5jl6p7mv220s2vf6z5pqi1n935z-xz-5.8.1 857952
/nix/store/xgavznqg1ay2hycpp7yy9ia1n751jcla-bzip2-1.0.8 84856
/nix/store/1nqqjacc6dnj61jlpgz5hk9zdjbfidbr-elfutils-0.194 4161208
/nix/store/2f7yzmvcsydw38zr369l9xpk63v1ld5q-gmp-with-cxx-6.3.0 787528
/nix/store/yijhn548p2589pkybgvbhll09bqsxy0q-ncurses-6.5 3799856
/nix/store/41cgbkwax6pd1sgi8l81mamv6rvarryj-readline-8.3p1 510488
/nix/store/35yc81pz0q5yba14lxhn5r3jx5yg6c3l-bash-interactive-5.3p3 7407600
/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9 735424
/nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0 787528
/nix/store/b9p0zpa93hwvh4d0r1rmgc2500yx2ldn-libffi-3.5.2 73816
/nix/store/gdni20c8009xdz8gms6yn1r2hfhmk1jk-numactl-2.0.18 276416
/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5 15361600
/nix/store/fwfpzqrvzhpjp91rbnq64z07diyicbwh-acl-2.3.2 128224
/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8 1635328
/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115 751480
/nix/store/3d8riwhf4bn18y0jsqn7vy4p25xbwi3h-oniguruma-6.9.10-lib 709584
/nix/store/gs6yqc24w093xsnnz3kkhls8jz7pnffy-jq-1.8.1 432224
/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin 35680
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3 1848648
/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2 3046184
/nix/store/2mdkbb2rq5azjdi1y33f23xr7r2n1zhr-nix-prefetch-darcs 7576
total 104361288
$ numfmt --to=iec 104361288
100M
```

After (577 script, 90M closure) #462164:

```console
$ cat (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs
#!/nix/store/3vby9nf3vjvl45ja9bcpwcn9p2cv3gh9-dash-0.5.13.1/bin/dash
set -eu
export PATH="/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/bin:/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin:/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5/bin:/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin:/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin:$PATH"
export HOME="/homeless-shelter"
exec /nix/store/3vby9nf3vjvl45ja9bcpwcn9p2cv3gh9-dash-0.5.13.1/bin/dash /nix/store/290mvs1yzcl5a19ikgrii5bd7ry9267b-nix-prefetch-darcs "$@"
$ stat -c "%s" (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs | numfmt --to=iec
577
$ nix path-info -rs (nix-build -A nix-prefetch-darcs) | awk '{sum+=$2} {printf "%s %s\n", $1, $2} END {printf "total %s\n", sum}'
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc 201848
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1 2078896
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8 368208
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66 30184344
/nix/store/12qcfbv6bgmxi1jd2dcddy25ijpcgj60-attr-2.5.2 92720
/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0 9278592
/nix/store/64q3424klqaq5bq409nrmjmiyrs04k2a-json-c-0.18 251040
/nix/store/27r2vkndmz7q6gni64l84j46igsz7km4-c-ares-1.34.5 282744
/nix/store/50b381c1c7h4ll8a40wqh3fcknwpnnck-ngtcp2-1.17.0 485000
/nix/store/h7rm00s43k24p73qw7wv1dw8iziqc054-keyutils-1.6.3-lib 42872
/nix/store/9z2jg63df52gd4nmbggjcw41cdi4m14p-krb5-1.22.1-lib 2855192
/nix/store/cn8ppsx5dns0n4naa4k5sc0siymg41vw-nghttp2-1.67.1-lib 218904
/nix/store/1rd1dikwmy9gnlk5911gf2wf5r8k9wdg-publicsuffix-list-0-unstable-2025-10-08 328504
/nix/store/d3fj7k3aya8slkgm72gn5izyvnlkgx73-libpsl-0.21.5 113504
/nix/store/ggxfzhsmd3m54fac5xph7kva38k44mc2-nghttp3-1.12.0 216560
/nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1 132264
/nix/store/jrczm01vajmmh23wrzbgk51plwn7lfsi-libssh2-1.11.1 333896
/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc 201848
/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib 9982176
/nix/store/s7vmxmhkq439cjb7ag9w198p6dk7kl0w-zstd-1.5.7 1214576
/nix/store/v8czfabwiry1aik0j3b4mqkqvn7vnxfi-brotli-1.1.0-lib 955928
/nix/store/8idis3j5l13c3x74jl8xly0k4qyk9mx6-curl-8.17.0 1102472
/nix/store/q5vlz5jl6p7mv220s2vf6z5pqi1n935z-xz-5.8.1 857952
/nix/store/xgavznqg1ay2hycpp7yy9ia1n751jcla-bzip2-1.0.8 84856
/nix/store/1nqqjacc6dnj61jlpgz5hk9zdjbfidbr-elfutils-0.194 4161208
/nix/store/290mvs1yzcl5a19ikgrii5bd7ry9267b-nix-prefetch-darcs 5304
/nix/store/2f7yzmvcsydw38zr369l9xpk63v1ld5q-gmp-with-cxx-6.3.0 787528
/nix/store/3d8riwhf4bn18y0jsqn7vy4p25xbwi3h-oniguruma-6.9.10-lib 709584
/nix/store/yijhn548p2589pkybgvbhll09bqsxy0q-ncurses-6.5 3799856
/nix/store/nl7g7gvx5ikrayb0ck53xfwdpj4462vv-libedit-20251016-3.1 267656
/nix/store/3vby9nf3vjvl45ja9bcpwcn9p2cv3gh9-dash-0.5.13.1 193656
/nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0 787528
/nix/store/b9p0zpa93hwvh4d0r1rmgc2500yx2ldn-libffi-3.5.2 73816
/nix/store/fwfpzqrvzhpjp91rbnq64z07diyicbwh-acl-2.3.2 128224
/nix/store/gdni20c8009xdz8gms6yn1r2hfhmk1jk-numactl-2.0.18 276416
/nix/store/gs6yqc24w093xsnnz3kkhls8jz7pnffy-jq-1.8.1 432224
/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5 15361600
/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8 1635328
/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115 751480
/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin 35680
/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2 3046184
/nix/store/hq06l9ddkx9g71alk8909icxgid74aig-nix-prefetch-darcs 1080
total 94319248
$ numfmt --to=iec 94319248
90M
```

After (1.6K script, 92M closure) this merge request:

```console
$ cat (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs
#! /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9/bin'':'/':'}
PATH='/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin'':'/':'}
PATH='/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin'':'/':'}
PATH='/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin'':'/':'}
PATH='/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/bin'':'/':'}
PATH='/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5/bin'':'/':'}
PATH='/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export HOME='/homeless-shelter'
exec -a "$0" "/nix/store/w21cdf8nws4c9c0b3752ykikkdg15ip0-nix-prefetch-darcs/bin/.nix-prefetch-darcs-wrapped"  "$@" 
$ stat -c "%s" (nix-build -A nix-prefetch-darcs)/bin/nix-prefetch-darcs | numfmt --to=iec
1.6K
$ nix path-info -rs (nix-build -A nix-prefetch-darcs) | awk '{sum+=$2} {printf "%s %s\n", $1, $2} END {printf "total %s\n", sum}'
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc 201848
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1 2078896
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8 368208
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66 30184344
/nix/store/12qcfbv6bgmxi1jd2dcddy25ijpcgj60-attr-2.5.2 92720
/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0 9278592
/nix/store/64q3424klqaq5bq409nrmjmiyrs04k2a-json-c-0.18 251040
/nix/store/27r2vkndmz7q6gni64l84j46igsz7km4-c-ares-1.34.5 282744
/nix/store/50b381c1c7h4ll8a40wqh3fcknwpnnck-ngtcp2-1.17.0 485000
/nix/store/h7rm00s43k24p73qw7wv1dw8iziqc054-keyutils-1.6.3-lib 42872
/nix/store/9z2jg63df52gd4nmbggjcw41cdi4m14p-krb5-1.22.1-lib 2855192
/nix/store/cn8ppsx5dns0n4naa4k5sc0siymg41vw-nghttp2-1.67.1-lib 218904
/nix/store/1rd1dikwmy9gnlk5911gf2wf5r8k9wdg-publicsuffix-list-0-unstable-2025-10-08 328504
/nix/store/d3fj7k3aya8slkgm72gn5izyvnlkgx73-libpsl-0.21.5 113504
/nix/store/ggxfzhsmd3m54fac5xph7kva38k44mc2-nghttp3-1.12.0 216560
/nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1 132264
/nix/store/jrczm01vajmmh23wrzbgk51plwn7lfsi-libssh2-1.11.1 333896
/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc 201848
/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib 9982176
/nix/store/s7vmxmhkq439cjb7ag9w198p6dk7kl0w-zstd-1.5.7 1214576
/nix/store/v8czfabwiry1aik0j3b4mqkqvn7vnxfi-brotli-1.1.0-lib 955928
/nix/store/8idis3j5l13c3x74jl8xly0k4qyk9mx6-curl-8.17.0 1102472
/nix/store/q5vlz5jl6p7mv220s2vf6z5pqi1n935z-xz-5.8.1 857952
/nix/store/xgavznqg1ay2hycpp7yy9ia1n751jcla-bzip2-1.0.8 84856
/nix/store/1nqqjacc6dnj61jlpgz5hk9zdjbfidbr-elfutils-0.194 4161208
/nix/store/2f7yzmvcsydw38zr369l9xpk63v1ld5q-gmp-with-cxx-6.3.0 787528
/nix/store/3d8riwhf4bn18y0jsqn7vy4p25xbwi3h-oniguruma-6.9.10-lib 709584
/nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0 787528
/nix/store/b9p0zpa93hwvh4d0r1rmgc2500yx2ldn-libffi-3.5.2 73816
/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9 735424
/nix/store/fwfpzqrvzhpjp91rbnq64z07diyicbwh-acl-2.3.2 128224
/nix/store/gdni20c8009xdz8gms6yn1r2hfhmk1jk-numactl-2.0.18 276416
/nix/store/gs6yqc24w093xsnnz3kkhls8jz7pnffy-jq-1.8.1 432224
/nix/store/yijhn548p2589pkybgvbhll09bqsxy0q-ncurses-6.5 3799856
/nix/store/hzyqx0knqm0wc5kdiq1lsgxkbnxzwq63-darcs-2.18.5 15361600
/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8 1635328
/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115 751480
/nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin 35680
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3 1848648
/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2 3046184
/nix/store/w21cdf8nws4c9c0b3752ykikkdg15ip0-nix-prefetch-darcs 7560
total 96443184
$ numfmt --to=iec 96443184
92M
```

This `bash` (1.8M) + unused `gnused` (719K) over `dash` (190K) accounts for the 2.1M difference between these 2 merge requests, but this one makes a big gain with only a 2-line diff & is an obvious improvement.

Reviewed-by: toastal <toastal@users.noreply.github.com>
