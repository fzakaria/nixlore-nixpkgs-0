From: "trollzer64" <trollzer64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anytype-heart
Date: Thu, 10 Dec 2026 04:44:57 +0000
Message-ID: <600159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600159
X-GitHub-Login: trollzer64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

1. Run `nix build --impure --show-trace --print-build-logs 'github:NixOS/nixpkgs/4d32be5ef474bfdd57d7074c70e61e1f029b62af#anytype-heart'`
2. The result is a build failure on `libtantivy_go.a` with:
```
(.text._RNvMs0_CsjTUuRzYwoz5_9zstd_safeNtB5_4CCtx9try_clone+0x3b): undefined reference to `ZSTD_copyCCtx'
(.text._RNvMs5_CsjTUuRzYwoz5_9zstd_safeNtB5_4DCtx9try_clone+0x20): undefined reference to `ZSTD_copyDCtx'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/ihcrcrxrwsdp7a818jlbbj10yix1x8k1-anytype-heart-0.51.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sxsywnggsyqn734sbva2s55nlwxq4pd4-anytype-heart-0.51.7
       Last 25 log lines:
       > go: downloading github.com/gammazero/chanqueue v1.1.2
       > go: downloading github.com/ipfs/go-cidutil v0.1.2
       > go: downloading github.com/ipfs/go-dsqueue v0.2.0
       > go: downloading github.com/go-playground/locales v0.14.1
       > go: downloading github.com/polydawn/refmt v0.90.0
       > go: downloading go.opentelemetry.io/otel/metric v1.46.0
       > go: downloading github.com/go-logr/logr v1.4.4
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading go.opentelemetry.io/auto/sdk v1.2.1
       > go: downloading modernc.org/memory v1.12.1
       > go: downloading modernc.org/mathutil v1.7.1
       > go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
       > # github.com/mattn/go-sqlite3
       > sqlite3-binding.c: In function 'sqlite3ShadowTableName':
       > sqlite3-binding.c:123133:9: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
       > 123133 |   zTail = strrchr(zName, '_');
       >        |         ^
       > # github.com/anyproto/anytype-heart/cmd/grpcserver
       > /nix/store/92zssd8lndv5r3p3yils8iyl19wy51vy-go-1.27.4/share/go/pkg/tool/linux_amd64/link: running g++ failed: exit status 1
       > /nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/g++ -m64 -o $WORK/b001/exe/a.out -Wl,--export-dynamic-symbol=_cgo_panic -Wl,--export-dynamic-symbol=_cgo_topofstack -Wl,--export-dynamic-symbol=authorizerTrampoline -Wl,--export-dynamic-symbol=callbackTrampoline -Wl,--export-dynamic-symbol=commitHookTrampoline -Wl,--export-dynamic-symbol=compareTrampoline -Wl,--export-dynamic-symbol=crosscall2 -Wl,--export-dynamic-symbol=doneTrampoline -Wl,--export-dynamic-symbol=preUpdateHookTrampoline -Wl,--export-dynamic-symbol=rollbackHookTrampoline -Wl,--export-dynamic-symbol=secp256k1GoPanicError -Wl,--export-dynamic-symbol=secp256k1GoPanicIllegal -Wl,--export-dynamic-symbol=stepTrampoline -Wl,--export-dynamic-symbol=updateHookTrampoline -Wl,--compress-debug-sections=zlib /build/go-link-2836458298/go.o /build/go-link-2836458298/000000.o /build/go-link-2836458298/000001.o /build/go-link-2836458298/000002.o /build/go-link-2836458298/000003.o /build/go-link-2836458298/000004.o /build/go-link-2836458298/000005.o /build/go-link-2836458298/000006.o /build/go-link-2836458298/000007.o /build/go-link-2836458298/000008.o /build/go-link-2836458298/000009.o /build/go-link-2836458298/000010.o /build/go-link-2836458298/000011.o /build/go-link-2836458298/000012.o /build/go-link-2836458298/000013.o /build/go-link-2836458298/000014.o /build/go-link-2836458298/000015.o /build/go-link-2836458298/000016.o /build/go-link-2836458298/000017.o /build/go-link-2836458298/000018.o /build/go-link-2836458298/000019.o /build/go-link-2836458298/000020.o /build/go-link-2836458298/000021.o /build/go-link-2836458298/000022.o /build/go-link-2836458298/000023.o /build/go-link-2836458298/000024.o /build/go-link-2836458298/000025.o /build/go-link-2836458298/000026.o /build/go-link-2836458298/000027.o /build/go-link-2836458298/000028.o /build/go-link-2836458298/000029.o /build/go-link-2836458298/000030.o /build/go-link-2836458298/000031.o /build/go-link-2836458298/000032.o /build/go-link-2836458298/000033.o /build/go-link-2836458298/000034.o /build/go-link-2836458298/000035.o /build/go-link-2836458298/000036.o /build/go-link-2836458298/000037.o /build/go-link-2836458298/000038.o /build/go-link-2836458298/000039.o /build/go-link-2836458298/000040.o /build/go-link-2836458298/000041.o /build/go-link-2836458298/000042.o /build/go-link-2836458298/000043.o /build/go-link-2836458298/000044.o /build/go-link-2836458298/000045.o /build/go-link-2836458298/000046.o /build/go-link-2836458298/000047.o /build/go-link-2836458298/000048.o /build/go-link-2836458298/000049.o /build/go-link-2836458298/000050.o /build/go-link-2836458298/000051.o /build/go-link-2836458298/000052.o /build/go-link-2836458298/000053.o /build/go-link-2836458298/000054.o /build/go-link-2836458298/000055.o /build/go-link-2836458298/000056.o /build/go-link-2836458298/000057.o /build/go-link-2836458298/000058.o /build/go-link-2836458298/000059.o /build/go-link-2836458298/000060.o /build/go-link-2836458298/000061.o /build/go-link-2836458298/000062.o /build/go-link-2836458298/000063.o /build/go-link-2836458298/000064.o /build/go-link-2836458298/000065.o /build/go-link-2836458298/000066.o /build/go-link-2836458298/000067.o /build/go-link-2836458298/000068.o /build/go-link-2836458298/000069.o /build/go-link-2836458298/000070.o /build/go-link-2836458298/000071.o /build/go-link-2836458298/000072.o /build/go-link-2836458298/000073.o /build/go-link-2836458298/000074.o /build/go-link-2836458298/000075.o /build/go-link-2836458298/000076.o /build/go-link-2836458298/000077.o /build/go-link-2836458298/000078.o /build/go-link-2836458298/000079.o /build/go-link-2836458298/000080.o /build/go-link-2836458298/000081.o /build/go-link-2836458298/000082.o /build/go-link-2836458298/000083.o /build/go-link-2836458298/000084.o /build/go-link-2836458298/000085.o /build/go-link-2836458298/000086.o /build/go-link-2836458298/000087.o /build/go-link-2836458298/000088.o /build/go-link-2836458298/000089.o /build/go-link-2836458298/000090.o /build/go-link-2836458298/000091.o /build/go-link-2836458298/000092.o /build/go-link-2836458298/000093.o /build/go-link-2836458298/000094.o /build/go-link-2836458298/000095.o /build/go-link-2836458298/000096.o /build/go-link-2836458298/000097.o /build/go-link-2836458298/000098.o /build/go-link-2836458298/000099.o /build/go-link-2836458298/000100.o /build/go-link-2836458298/000101.o /build/go-link-2836458298/000102.o /build/go-link-2836458298/000103.o /build/go-link-2836458298/000104.o /build/go-link-2836458298/000105.o /build/go-link-2836458298/000106.o /build/go-link-2836458298/000107.o /build/go-link-2836458298/000108.o /build/go-link-2836458298/000109.o /build/go-link-2836458298/000110.o /build/go-link-2836458298/000111.o /build/go-link-2836458298/000112.o /build/go-link-2836458298/000113.o /build/go-link-2836458298/000114.o /build/go-link-2836458298/000115.o /build/go-link-2836458298/000116.o /build/go-link-2836458298/000117.o /build/go-link-2836458298/000118.o /build/go-link-2836458298/000119.o /build/go-link-2836458298/000120.o /build/go-link-2836458298/000121.o /build/go-link-2836458298/000122.o /build/go-link-2836458298/000123.o /build/go-link-2836458298/000124.o /build/go-link-2836458298/000125.o /build/go-link-2836458298/000126.o /build/go-link-2836458298/000127.o /build/go-link-2836458298/000128.o /build/go-link-2836458298/000129.o /build/go-link-2836458298/000130.o /build/go-link-2836458298/000131.o /build/go-link-2836458298/000132.o /build/go-link-2836458298/000133.o /build/go-link-2836458298/000134.o /build/go-link-2836458298/000135.o /build/go-link-2836458298/000136.o /build/go-link-2836458298/000137.o /build/go-link-2836458298/000138.o /build/go-link-2836458298/000139.o /build/go-link-2836458298/000140.o /build/go-link-2836458298/000141.o /build/go-link-2836458298/000142.o /build/go-link-2836458298/000143.o /build/go-link-2836458298/000144.o /build/go-link-2836458298/000145.o /build/go-link-2836458298/000146.o /build/go-link-2836458298/000147.o /build/go-link-2836458298/000148.o /build/go-link-2836458298/000149.o /build/go-link-2836458298/000150.o /build/go-link-2836458298/000151.o /build/go-link-2836458298/000152.o /build/go-link-2836458298/000153.o /build/go-link-2836458298/000154.o /build/go-link-2836458298/000155.o /build/go-link-2836458298/000156.o /build/go-link-2836458298/000157.o /build/go-link-2836458298/000158.o /build/go-link-2836458298/000159.o /build/go-link-2836458298/000160.o /build/go-link-2836458298/000161.o /build/go-link-2836458298/000162.o /build/go-link-2836458298/000163.o /build/go-link-2836458298/000164.o /build/go-link-2836458298/000165.o /build/go-link-2836458298/000166.o /build/go-link-2836458298/000167.o /build/go-link-2836458298/000168.o /build/go-link-2836458298/000169.o /build/go-link-2836458298/000170.o /build/go-link-2836458298/000171.o /build/go-link-2836458298/000172.o /build/go-link-2836458298/000173.o /build/go-link-2836458298/000174.o /build/go-link-2836458298/000175.o /build/go-link-2836458298/000176.o /build/go-link-2836458298/000177.o /build/go-link-2836458298/000178.o /build/go-link-2836458298/000179.o /build/go-link-2836458298/000180.o /build/go-link-2836458298/000181.o /build/go-link-2836458298/000182.o /build/go-link-2836458298/000183.o /build/go-link-2836458298/000184.o -O2 -g -lresolv -O2 -g -lpthread -O2 -g -O2 -g -L/build/source/pkg/lib/localstore/ftsearch/../../../../deps/libs/linux-amd64-musl -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -O2 -g -lm -O2 -g -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -ldl -O2 -g -O2 -g -no-pie
       > /nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: /build/source/pkg/lib/localstore/ftsearch/../../../../deps/libs/linux-amd64-musl/libtantivy_go.a(zstd_safe-85e1fe6c88c57805.zstd_safe.e7cefa7534a8af81-cgu.0.rcgu.o): in function `<zstd_safe::CCtx>::try_clone':
       > (.text._RNvMs0_CsjTUuRzYwoz5_9zstd_safeNtB5_4CCtx9try_clone+0x3b): undefined reference to `ZSTD_copyCCtx'
       > /nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: /build/source/pkg/lib/localstore/ftsearch/../../../../deps/libs/linux-amd64-musl/libtantivy_go.a(zstd_safe-85e1fe6c88c57805.zstd_safe.e7cefa7534a8af81-cgu.0.rcgu.o): in function `<zstd_safe::DCtx>::try_clone':
       > (.text._RNvMs5_CsjTUuRzYwoz5_9zstd_safeNtB5_4DCtx9try_clone+0x20): undefined reference to `ZSTD_copyDCtx'
       > collect2: error: ld returned 1 exit status
```
### Additional context

This was included on the `zstd 1.6.0` [changelog](https://github.com/meta/zstd/releases/tag/v1.6.0): https://github.com/meta/zstd/pull/4960, "Remove deprecated ZSTD_copyCCtx() and ZSTD_copyDCtx()".
The current `zstd` version on 26.11 is 1.6.0, so I changed the `zstd` version via overlay to 1.5.7 and the build was successful.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261208.4d32be5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/9r075ydffg4gvx5w32rl0hvprm56cq20-source`

### Notify maintainers

@autrimpo @Adda0 @kira-bruneau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600159
