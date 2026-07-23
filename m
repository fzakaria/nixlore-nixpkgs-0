From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyperscan: mark static build broken, replace pcre with pcre2; rspamd: pcre -> pcre2; 4.1.0 -> 4.1.2
Date: Thu, 23 Jul 2026 19:22:46 +0000
Message-ID: <544972.c5062444554@nixpkgs.nixlore.dev>
In-Reply-To: <544972@nixpkgs.nixlore.dev>
References: <544972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544972#issuecomment-5062444554
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a single libpcre2.

```
$ lddtree result/bin/rspamd
result/bin/rspamd (interpreter => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/ld-linux-x86-64.so.2)
    librspamd-server.so => /nix/store/xx1q5lr70j9bz695gs26shzzn1824y1k-rspamd-4.1.2/lib/rspamd/librspamd-server.so
    librspamd-replxx.so => /nix/store/xx1q5lr70j9bz695gs26shzzn1824y1k-rspamd-4.1.2/lib/rspamd/librspamd-replxx.so
    librspamd-actrie.so => /nix/store/xx1q5lr70j9bz695gs26shzzn1824y1k-rspamd-4.1.2/lib/rspamd/librspamd-actrie.so
    librspamd-ev.so => /nix/store/xx1q5lr70j9bz695gs26shzzn1824y1k-rspamd-4.1.2/lib/rspamd/librspamd-ev.so
    librspamd-kann.so => /nix/store/xx1q5lr70j9bz695gs26shzzn1824y1k-rspamd-4.1.2/lib/rspamd/librspamd-kann.so
    libdl.so.2 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libdl.so.2
    librt.so.1 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/librt.so.1
    libresolv.so.2 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libresolv.so.2
    libpthread.so.0 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libpthread.so.0
    libluajit-5.1.so.2 => /nix/store/kbdhjfcrq0qahfv9h65gabn0aslj3q7n-luajit-2.1.1774638290/lib/libluajit-5.1.so.2
    libjemalloc.so.2 => /nix/store/623ds06gdzn0i7in35cqsx6gmp8xfp75-jemalloc-5.3.1/lib/libjemalloc.so.2
    libglib-2.0.so.0 => /nix/store/y3z5sr16sxd50bgcn2zkn46afn8fy0na-glib-2.88.1/lib/libglib-2.0.so.0
    libpcre2-8.so.0 => /nix/store/zva95q4jh61f9i0cflab5d16wlck9ch5-pcre2-10.47/lib/libpcre2-8.so.0
    libsqlite3.so => /nix/store/5vsi9mzjw741bqzg23vhzhln98z4p6m9-sqlite-3.53.3/lib/libsqlite3.so
    libicuuc.so.78 => /nix/store/25q1byw51v076fk0cbx1f85dlsf946wy-icu4c-78.3/lib/libicuuc.so.78
        libicudata.so.78 => /nix/store/25q1byw51v076fk0cbx1f85dlsf946wy-icu4c-78.3/lib/libicudata.so.78
    libicuio.so.78 => /nix/store/25q1byw51v076fk0cbx1f85dlsf946wy-icu4c-78.3/lib/libicuio.so.78
    libicui18n.so.78 => /nix/store/25q1byw51v076fk0cbx1f85dlsf946wy-icu4c-78.3/lib/libicui18n.so.78
    libssl.so.3 => /nix/store/wn3g9b8f6m2z4ig76lipaijxgkf0pi1m-openssl-3.6.3/lib/libssl.so.3
    libcrypto.so.3 => /nix/store/wn3g9b8f6m2z4ig76lipaijxgkf0pi1m-openssl-3.6.3/lib/libcrypto.so.3
    libz.so.1 => /nix/store/78x9i5x1wpqw4kq0h39b8f35abcv156h-zlib-1.3.2/lib/libz.so.1
    libsodium.so.26 => /nix/store/v0gw4s3pkvw84k2xs92whh2rw993y3xx-libsodium-1.0.22-unstable-2026-04-16/lib/libsodium.so.26
    libarchive.so.13 => /nix/store/n5hsakgs8pari6bak9x6v4wbizrcckx6-libarchive-3.8.8-lib/lib/libarchive.so.13
        libacl.so.1 => /nix/store/xmfpij0wr7h2falwx5aymm0h4477s37h-acl-2.4.0/lib/libacl.so.1
        libbz2.so.1 => /nix/store/w7dr4vs79wc59bqpx5r1nj4i8gachbwb-bzip2-1.0.8/lib/libbz2.so.1
        liblzma.so.5 => /nix/store/s1lb5pzrkgvr97jamn0wx238fmvn3klp-xz-5.8.3/lib/liblzma.so.5
        libxml2.so.16 => /nix/store/zz54khrv200gphr59xncx9zwa1yl80wh-libxml2-2.15.3/lib/libxml2.so.16
    libhs.so.5 => /nix/store/js0dkg87q43cwvybgdf263kmychgiyzz-vectorscan-5.4.12/lib/libhs.so.5
    libatomic.so.1 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libatomic.so.1
    libxxhash.so.0 => /nix/store/ylm4x32202y4srn8h3z073wb3y92b14j-xxhash-0.8.3/lib/libxxhash.so.0
    libzstd.so.1 => /nix/store/13id30w3rvgj24nnz34f7qrncz48zd7l-zstd-1.5.7/lib/libzstd.so.1
    libstdc++.so.6 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libstdc++.so.6
    libm.so.6 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libm.so.6
    libgcc_s.so.1 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libgcc_s.so.1
    libc.so.6 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
