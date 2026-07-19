From: "verement" <verement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs (cross-compile)
Date: Sun, 19 Jul 2026 22:37:00 +0000
Message-ID: <543641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543641
X-GitHub-Login: verement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix-build 'channel:nixos-26.05' -A pkgsCross.aarch64-multiplatform-musl.nodejs`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
…
./deps/cares/configure
configure flags: --prefix=/nix/store/5h6bha4p64xnnidv4jq8slxl38kjhlpf-nodejs-slim-aarch64-unknown-linux-musl-24.18.0 --ninja --with-intl=system-icu --openssl-use-def-ca-store --no-cross-compiling --dest-os=linux --dest-cpu=arm64 --emulator=/nix/store/a9ijhcsqgjasmk2p1rn11mp83506c12y-qemu-user-10.2.4/bin/qemu-aarch64 --shared-ada --shared-ada-libpath=/nix/store/p0a85favhhaklb63r8vrpdh0xlmywl7v-ada-aarch64-unknown-linux-musl-3.4.4/lib --shared-brotli --shared-brotli-libpath=/nix/store/d3g8kq4w764xjxas0c579qbrqv1s67ky-brotli-aarch64-unknown-linux-musl-1.2.0-lib/lib --shared-cares --shared-cares-libpath=/nix/store/g42gir72qvr9rjych6h46hjq2qkd5rhb-c-ares-aarch64-unknown-linux-musl-1.34.8/lib --shared-http-parser --shared-http-parser-libpath=/nix/store/hvri5r36c8ylffpchyi2hb7xfzzdg0ap-llhttp-aarch64-unknown-linux-musl-9.4.2/lib --shared-libuv --shared-libuv-libpath=/nix/store/1a27j9i3zafbp3dh97gplyz5clb03gxj-libuv-aarch64-unknown-linux-musl-1.52.1/lib --shared-merve --shared-merve-libpath=/nix/store/n159bhczq8q5lm1x5lgls7xz3jklcwwf-merve-aarch64-unknown-linux-musl-1.2.2/lib --shared-nghttp2 --shared-nghttp2-libpath=/nix/store/ygkyfmzijmiv494y89dmsrcqxb84r35z-nghttp2-aarch64-unknown-linux-musl-1.69.0-lib/lib --shared-nghttp3 --shared-nghttp3-libpath=/nix/store/fpgxi5rh7x440szhmlq9pp2xxlprydzs-nghttp3-aarch64-unknown-linux-musl-1.15.0/lib --shared-ngtcp2 --shared-ngtcp2-libpath=/nix/store/c962lpajynznl630lndgfjaxygawp28j-ngtcp2-aarch64-unknown-linux-musl-1.22.1/lib --shared-openssl --shared-openssl-libpath=/nix/store/w6xd24sks6b5bi0102n0bdkmys447yhy-openssl-aarch64-unknown-linux-musl-3.6.3/lib --shared-simdjson --shared-simdjson-libpath=/nix/store/xss8q439ah95x1s043icr86hjfpcsqqz-simdjson-aarch64-unknown-linux-musl-4.6.4/lib --shared-simdutf --shared-simdutf-libpath=/nix/store/5hys673shjk89sgah8p7vfy4b9gqzr4l-simdutf-aarch64-unknown-linux-musl-6.5.0/lib --shared-sqlite --shared-sqlite-libpath=/nix/store/mgjwim9mf3kh7wmbfqc2gv9ysvcvc34y-sqlite-aarch64-unknown-linux-musl-3.51.2/lib --shared-uvwasi --shared-uvwasi-libpath=/nix/store/jp55m2frdwbfccqh3qj9mknx4lj6awv7-uvwasi-aarch64-unknown-linux-musl-0.0.23/lib --shared-zlib --shared-zlib-libpath=/nix/store/4bxhidr2a0kvh168diq3vjbbsgl42fj7-zlib-aarch64-unknown-linux-musl-1.3.2/lib --shared-zstd --shared-zstd-libpath=/nix/store/wa0kz4x72h626w5r363j3hnmgi7y9218-zstd-aarch64-unknown-linux-musl-1.5.7/lib
/nix/store/pd2xysms515hc3n2f627n3mn81p9bx6c-stdenv-linux/setup: line 1503: /nix/store/278cwwz47fdz1z4s9b7fv0s860vvj18c-python3-aarch64-unknown-linux-musl-3.13.14/bin/python3.13: cannot execute binary file: Exec format error
```

### Additional context

This package could be cross-compiled correctly using the above steps to reproduce in a prior release of 26.05.

According to a `git bisect`, the cross-compilation build appears to have been broken by commit 75bf6c70e756a0e2e529cfb824797e6f026a50d8.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.5092.4382ed2b7a68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/mssrmf11hfjv6lb512pdhxlan3a0yr65-nixos-26.05/nixos`


### Notify maintainers

@aduh95 @kataokatsuki 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543641
