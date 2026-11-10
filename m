From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Tue, 10 Nov 2026 00:28:42 +0000
Message-ID: <585491.c6755312439@nixpkgs.nixlore.dev>
In-Reply-To: <585491@nixpkgs.nixlore.dev>
References: <585491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585491#issuecomment-6755312439
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store --realize /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build
these 3 paths will be fetched (72.47 MiB download, 72.47 MiB unpacked):
  /nix/store/81nrcqdavslbj6352l5452v1nrh6gad2-bootstrap-tools.tar.xz
  /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build
  /nix/store/hb2is85ahvih7vb78i5xna0mm22s0h3h-unpack.nar.xz
copying path '/nix/store/81nrcqdavslbj6352l5452v1nrh6gad2-bootstrap-tools.tar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/hb2is85ahvih7vb78i5xna0mm22s0h3h-unpack.nar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build' from 'https://cache.nixos.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build

$ aws s3 cp --recursive --acl public-read /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/ s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b
upload: ../../../../../../nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/unpack.nar.xz to s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/unpack.nar.xz
upload: ../../../../../../nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/bootstrap-tools.tar.xz

$ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b ./
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/unpack.nar.xz to ./unpack.nar.xz
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

$ sha256sum bootstrap-tools.tar.xz unpack.nar.xz
a4e51821c6f36e63f41204e6fe5e9612223d488d5e743a942e31c97bfb4da930  bootstrap-tools.tar.xz
274f1e156ed507b21a243d2732c3de25479a314a0b52188c21e29e6c4f9167ed  unpack.nar.xz

$ sha256sum /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/*
a4e51821c6f36e63f41204e6fe5e9612223d488d5e743a942e31c97bfb4da930  /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/bootstrap-tools.tar.xz
274f1e156ed507b21a243d2732c3de25479a314a0b52188c21e29e6c4f9167ed  /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/unpack.nar.xz
```
