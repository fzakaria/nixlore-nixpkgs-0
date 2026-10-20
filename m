From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Tue, 20 Oct 2026 10:23:39 +0000
Message-ID: <576281.c6288777018@nixpkgs.nixlore.dev>
In-Reply-To: <576281@nixpkgs.nixlore.dev>
References: <576281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576281#issuecomment-6288777018
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store --realize /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build
these 3 paths will be fetched (72.65 MiB download, 72.65 MiB unpacked):
  /nix/store/gv4pagp7j639dv8fsrhvaycywb7kmyqj-bootstrap-tools.tar.xz
  /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build
  /nix/store/sw65nfh9r0i2fizwn35hfq6h23k2iak2-unpack.nar.xz
copying path '/nix/store/gv4pagp7j639dv8fsrhvaycywb7kmyqj-bootstrap-tools.tar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/sw65nfh9r0i2fizwn35hfq6h23k2iak2-unpack.nar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build' from 'https://cache.nixos.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build

$ aws s3 cp --recursive --acl public-read /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/ s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d
upload: ../../../../../../nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/unpack.nar.xz to s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/unpack.nar.xz
upload: ../../../../../../nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz

$ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d ./
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/unpack.nar.xz to ./unpack.nar.xz
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

$ sha256sum bootstrap-tools.tar.xz unpack.nar.xz
8b983e3791ae5ac0add2ae40d200369b86c53e37f1668d4555b43f470ec4b7b3  bootstrap-tools.tar.xz
f35a065014813baed8cee273efd6d6843075553504cdccb5cf013b63ffff4fb7  unpack.nar.xz

$ sha256sum /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/*
8b983e3791ae5ac0add2ae40d200369b86c53e37f1668d4555b43f470ec4b7b3  /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/bootstrap-tools.tar.xz
f35a065014813baed8cee273efd6d6843075553504cdccb5cf013b63ffff4fb7  /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/unpack.nar.xz
