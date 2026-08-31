From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Mon, 31 Aug 2026 20:59:17 +0000
Message-ID: <553976.c5484483918@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#issuecomment-5484483918
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For size comparisons, on x86_64-linux, the binary closure of `curlMinimal` is 157 MB before this change, and 140 MB after.

I was slightly surprised to see the binary closure includes things like the source package, so it might be possible to shave some more size off the closure by working out why that's happening and avoiding it.

Full query output
```
# Before
$ nix eval --raw github:NixOS/nixpkgs?ref=master#curlMinimal.drvPath | xargs nix-store --realise | xargs nix-store --query --requisites | xargs du -hsc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
2.0M    /nix/store/yh8rykx8wakl1ccn8rc351f6r2wbg4cn-libunistring-1.4.2
408K    /nix/store/nga9d6m9iplygw3iqghk2g840nz7b0gy-libidn2-2.3.8
200K    /nix/store/ssvq1r0xd8f7paf6zqgpfql1a4drwhy2-xgcc-15.3.0-libgcc
35M     /nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84
196K    /nix/store/wi6kaycsa2479qrxv9xy6yg3q5ggfs6j-gcc-15.3.0-libgcc
10M     /nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib
232K    /nix/store/d4wj0svs73h1p0726a7k3vi4vkic8qb5-nghttp2-1.70.0-lib
292K    /nix/store/54rqnl07mbj27r1w2c3rqk3xy29i4180-c-ares-1.34.8
244K    /nix/store/h9pdi3jg3y6s47kndl7v4421y9g3vs2n-libev-4.33
8.9M    /nix/store/hg41dqig0qxm7shyi0a0xkw29a14i3js-openssl-3.6.3
3.3M    /nix/store/whwwhcl6nixf5vixjwxsrn7fgrs40lvh-nghttp2-1.70.0
252K    /nix/store/13av26aw2dvxngh031pyj2b3hd609bq8-nghttp2-1.70.0-dev
156K    /nix/store/8jnb0l7s676sp8p1mh8n2188gk6vjgwp-acl-2.4.0
104K    /nix/store/bb2jb295969rw2xmijf6s578yb0pxypr-attr-2.6.0
784K    /nix/store/bmyw1idq6xyp1h4ksmb14s4imwnf8vwa-gmp-with-cxx-6.3.0
1.8M    /nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11
1.3M    /nix/store/63b5kdhvzs4sq7xgg8bikkvdv3kf7c7p-openssl-3.6.3-bin
2.3M    /nix/store/3zlj0508348qn8y0f45y7f7954amigpp-openssl-3.6.3-dev
136K    /nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2
340K    /nix/store/mp4xhfghdxp0db0jf3k5iqack3ms3x9k-libssh2-1.11.1
96K     /nix/store/5r15jkp5jpxnpj20ss5ii1c3869flnl2-libssh2-1.11.1-dev
48K     /nix/store/jg66vcyjabrdwfm6v8bz65vbpxfkhyal-keyutils-1.6.3-lib
2.9M    /nix/store/adhjdycq6m1n6ljzm9ifp843y2my6zd8-krb5-1.22.2-lib
1.2M    /nix/store/79q8jwvn8agi5vd2gjnv4km9m5mww1v9-curl-8.21.0
1.9M    /nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15
376K    /nix/store/brplhn4xi34zy9yx8fdnk8yphi68f4ii-curl-8.21.0-bin
88K     /nix/store/f8wrvp7x5l6gha8x862nslzsd4jsidvy-curl-8.21.0-man
2.1M    /nix/store/fspwma509krlfg0li0lvs9wkij6nj5s6-curl-8.21.0-devdoc
2.8M    /nix/store/jzx0a9klq9y6776kz1603j8zk3qlr18j-curl-8.21.0.tar.xz
152K    /nix/store/pfww4nv3wkgpyk1jvqqpz6ymxgj7cbbh-libxcrypt-4.5.2
60M     /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3
4.9M    /nix/store/kg1prkv6i6xsp5ck496vwxafrn82y69h-curl-8.21.0-debug
152K    /nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static
132K    /nix/store/nd34kmibbq6y7qmp78rhw38adsj5ffd0-zlib-1.3.2-dev
12M     /nix/store/zz125vwahb637g5ckl046ll8fcqmc8pk-ncurses-6.6
272K    /nix/store/wc1z9b7r9q9cxf5cyw48v9kgcvs67cdq-libedit-20260508-3.1
1.5M    /nix/store/y369289m6612gqnj52na0w3lkxzspml6-krb5-1.22.2
868K    /nix/store/vi30qsxi49vxw37ax0zd0mvsllmsiawp-krb5-1.22.2-dev
300K    /nix/store/l1s4qcalw145476g36q7lfj1wnbryl3h-curl-8.21.0-dev
157M    total

# After
$ nix eval --raw github:NixOS/nixpkgs?ref=pull/553976/merge#curlMinimal.drvPath | xargs nix-store --realise | xargs nix-store --query --requisites | xargs du -hsc 
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
2.0M    /nix/store/yh8rykx8wakl1ccn8rc351f6r2wbg4cn-libunistring-1.4.2
408K    /nix/store/nga9d6m9iplygw3iqghk2g840nz7b0gy-libidn2-2.3.8
200K    /nix/store/ssvq1r0xd8f7paf6zqgpfql1a4drwhy2-xgcc-15.3.0-libgcc
35M     /nix/store/n51dhmdbik1kfrsm62j5knavmigwrl1a-glibc-2.42-84
196K    /nix/store/wi6kaycsa2479qrxv9xy6yg3q5ggfs6j-gcc-15.3.0-libgcc
10M     /nix/store/0vqb1mcas5j8dv6bhbrshinlgsg6bvgi-gcc-15.3.0-lib
232K    /nix/store/d4wj0svs73h1p0726a7k3vi4vkic8qb5-nghttp2-1.70.0-lib
292K    /nix/store/54rqnl07mbj27r1w2c3rqk3xy29i4180-c-ares-1.34.8
244K    /nix/store/h9pdi3jg3y6s47kndl7v4421y9g3vs2n-libev-4.33
8.9M    /nix/store/hg41dqig0qxm7shyi0a0xkw29a14i3js-openssl-3.6.3
3.3M    /nix/store/whwwhcl6nixf5vixjwxsrn7fgrs40lvh-nghttp2-1.70.0
252K    /nix/store/13av26aw2dvxngh031pyj2b3hd609bq8-nghttp2-1.70.0-dev
156K    /nix/store/8jnb0l7s676sp8p1mh8n2188gk6vjgwp-acl-2.4.0
104K    /nix/store/bb2jb295969rw2xmijf6s578yb0pxypr-attr-2.6.0
784K    /nix/store/bmyw1idq6xyp1h4ksmb14s4imwnf8vwa-gmp-with-cxx-6.3.0
1.8M    /nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11
1.3M    /nix/store/63b5kdhvzs4sq7xgg8bikkvdv3kf7c7p-openssl-3.6.3-bin
2.3M    /nix/store/3zlj0508348qn8y0f45y7f7954amigpp-openssl-3.6.3-dev
1.9M    /nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15
1.1M    /nix/store/f5xw2xg8fiblipyvh6lx8nb9m4igxz4k-curl-8.21.0
292K    /nix/store/baqmix3729yb9spws8vs72ymnfm8zxg7-curl-8.21.0-bin
88K     /nix/store/lniridd9n4819g1slq5ym9fj70m8wdbj-curl-8.21.0-man
136K    /nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2
152K    /nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static
132K    /nix/store/nd34kmibbq6y7qmp78rhw38adsj5ffd0-zlib-1.3.2-dev
300K    /nix/store/5zahjv0l6k8ll5ixgxi4vh1qp5bi5rmj-curl-8.21.0-dev
2.8M    /nix/store/jzx0a9klq9y6776kz1603j8zk3qlr18j-curl-8.21.0.tar.xz
152K    /nix/store/pfww4nv3wkgpyk1jvqqpz6ymxgj7cbbh-libxcrypt-4.5.2
60M     /nix/store/kfqbfq23lafkrbhxxblzf65baqz5p1ia-perl-5.42.3
4.5M    /nix/store/wmyngby1i34gwqvc3wgsvcn5pxjgjr70-curl-8.21.0-debug
2.1M    /nix/store/xh3qnfpd5sfi9x3sawpw7yg1jlgj31nv-curl-8.21.0-devdoc
140M    total
```
