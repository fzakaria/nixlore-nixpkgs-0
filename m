From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update riscv64-unknown-linux-gnu bootstrap-files
Date: Sun, 15 Mar 2026 03:02:27 +0000
Message-ID: <498702.c4062067513@nixpkgs.nixlore.dev>
In-Reply-To: <498702@nixpkgs.nixlore.dev>
References: <498702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498702#issuecomment-4062067513
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-store --realize /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu
this path will be fetched (66.49 MiB download, 196.43 MiB unpacked):
  /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu
copying path '/nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu' from 'https://cache.nixos.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu

❯ aws s3 cp --recursive --acl public-read /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/ s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2
upload: ../../../../../../nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/busybox to s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2/busybox
upload: ../../../../../../nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2/bootstrap-tools.tar.xz

❯ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2 ./
download: s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2/busybox to ./busybox
download: s3://nixpkgs-tarballs/stdenv/riscv64-unknown-linux-gnu/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

❯ sha256sum bootstrap-tools.tar.xz busybox
eaff03cc1818b3a1ed469d047599186275b16d6c01677327f2fed3fb9acaf45b  bootstrap-tools.tar.xz
f2298575eae54935bd11d28f003faeb132dbcbd630e693a6e39fd54e4756da5e  busybox

❯ sha256sum /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/*
eaff03cc1818b3a1ed469d047599186275b16d6c01677327f2fed3fb9acaf45b  /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz
f2298575eae54935bd11d28f003faeb132dbcbd630e693a6e39fd54e4756da5e  /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/busybox
```
