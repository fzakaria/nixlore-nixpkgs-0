From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 21:31:52 +0000
Message-ID: <565635.c6481184439@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6481184439
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested: 

- pkgsCross.aarch64-multiplatform.caddy
- pkgsCross.riscv64.caddy
- pkgsCross.aarch64-multiplatform.matcha
- pkgsCross.aarch64-multiplatform.scripthaus
- pkgsi686Linux.caddy
- pkgsCross.riscv64.go
- pkgsCross.aarch64.go

runtime store paths for `pkgsCross.aarch64-multiplatform.go` diff before this pr and after
```diff
--- /tmp/.psub.E4r1kj   2026-10-28 16:44:19.297718856 -0400
+++ /tmp/.psub.CX9yCr   2026-10-28 16:44:19.365721808 -0400
@@ -9,25 +9,38 @@
 /nix/store/2l15gqrda27bvdh82bxrzipcsl68dnwk-libmpc-1.4.1
 /nix/store/3hk1ngk4hsk4s53v2s7sg096irdania4-acl-2.4.0
 /nix/store/3sj8msrsym648f35mk3gb3pp385hhk8r-gcc-16.2.0-libgcc
+/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib
+/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2
+/nix/store/3lrk5lgy76bpd0mfd7di2f4ygv08d3m8-aarch64-unknown-linux-gnu-binutils-2.46
 /nix/store/d2pxlphy1s0qcjafl9r23rwr73g8zpyj-linux-headers-7.2
 /nix/store/j64r0mf0yy7pvcbavlqidfnpsdnrldj2-glibc-2.44-57-bin
 /nix/store/3zlgjcfm8j3nscrldjv8izxciybg0nh3-glibc-2.44-57-dev
 /nix/store/4dlj512mv018xsr2jvrnzjd8n3wzpkpl-mailcap-aarch64-unknown-linux-gnu-2.1.54
 /nix/store/gil32cvf8ba3wrwwym4hzd99mz89hxz2-libgcc-aarch64-unknown-linux-gnu-16.2.0
 /nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57
-/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20
-/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib
+/nix/store/4r78clr6apl0nz0fzwdjk15h37ir3hmz-aarch64-unknown-linux-gnu-gcc-16.2.0-lib
+/nix/store/bf2l2g4dxj7pk2gkzqmjg94dhwzkd0p6-glibc-aarch64-unknown-linux-gnu-2.44-57-bin
 /nix/store/p5dwcn4wpyjmhnnzj6iwwwjynyc6yif0-pcre2-10.49
 /nix/store/c3f45pxlb81gzz4w1nym7lpznfypva7s-gnugrep-3.12
 /nix/store/pnwvsvwppd1lsamcxmiw6g7fp1k1g2j0-attr-2.6.0
 /nix/store/vs4bjcgq2r93adg875isf55hyn29dk09-gmp-with-cxx-6.3.0
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12
+/nix/store/aym83j136kv2qk48znzxipzw2q3wl06q-linux-headers-7.2
+/nix/store/kk0f0dj4xi7mpwx9w6x3pfdbkmpql09b-glibc-aarch64-unknown-linux-gnu-2.44-57-dev
+/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20
+/nix/store/vl4bvv35nbwmmsd7xlkdw0zixpl7yq29-expand-response-params
+/nix/store/fxw9rjbvnha1znmdjgw4ly14nzv6hdwa-aarch64-unknown-linux-gnu-binutils-wrapper-2.46
+/nix/store/7whfqxz5vs4kn8jiybvdj5k7ib6h4442-gmp-with-cxx-6.3.0
+/nix/store/rnxpzpjpvj8yfqh3mjwry1fjbv2r14gh-mpfr-4.2.2
+/nix/store/5v4famff6shizzpddr68jblxr2p972r9-libmpc-1.4.1
+/nix/store/jzjkyrj78xmlard089xbz5wlja9s32f2-isl-0.20
+/nix/store/nhb0pc8m11q194igm0dim99iwlfak5ni-aarch64-unknown-linux-gnu-gcc-16.2.0
+/nix/store/8ajnhsmi0q70cg8h5p4bnxmw0mgm4iag-aarch64-unknown-linux-gnu-gcc-wrapper-16.2.0
 /nix/store/jkz7a5kgwa1h16d8hkhjqlgm0xy5bkhw-expand-response-params
-/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2
 /nix/store/nrlcj9nncvchvk481zb3pg6df8gsj0pn-binutils-2.46-lib
 /nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46
 /nix/store/fi98g122a3kzbschgvbvsqvpyxrmqvvl-binutils-wrapper-2.46
 /nix/store/yi5d8g9kma5bhskfjllrjypd5d2xhvl1-isl-0.20
 /nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0
 /nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0
-/nix/store/5aynd0bgf0w4a5ll8ccwac9jl0w1mnzp-go-aarch64-unknown-linux-gnu-1.26.10
+/nix/store/5ila0y0ifxxrbw4hdw6fbswisfry8clm-go-aarch64-unknown-linux-gnu-1.26.10
```

Hitting it with a why-depends --precise, embedded within the crossed compiler is a ref to the build system's gcc wrapper. I wonder if hitting it will nukerefs upon cross would make it better? idk. Means that if you were to `nix-copy-closure` go to an actual aarch64 machine it would pull a bunch x86 stuff.
