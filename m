From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Wed, 22 Jul 2026 01:39:13 +0000
Message-ID: <544196.rc3626816849@nixpkgs.nixlore.dev>
In-Reply-To: <544196.rc3624126201@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev> <544196.rc3624126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#discussion_r3626816849
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
> @@ -2,7 +2,7 @@
>    fetchurl,
>    lib,
>    squashfsTools,
> -  stdenv,

I'm using an x86 device, and when packaging, it is indeed downloading the aarch64 compilation toolchain
```
deepin@nixos ~/nixpkgs ((b6e48ce9))> nix-build -A pkgsCross.aarch64-multiplatform.vivaldi-ffmpeg-codecs
these 3 derivations will be built:
  /nix/store/45i33yx1rg5y1ic9mkj3h8xg82k2m3r2-lz4-aarch64-unknown-linux-gnu-1.10.0.drv
  /nix/store/aavamy6zrw3hjnml9f62l8fz13k2p5xc-squashfs-aarch64-unknown-linux-gnu-4.7.5.drv
  /nix/store/s1rpr7dry0xnbia20gf3262mci4dw2r7-chromium-codecs-ffmpeg-extra-aarch64-unknown-linux-gnu-2026-05-18.drv
these 31 paths will be fetched (132.48 MiB download, 438.01 MiB unpacked):
  /nix/store/0ywypnhhnlr3pmchp50pqvqq6qi7wf78-CVE-2025-62813.patch
  /nix/store/zi4fl6wa5hbmz7a7ghn7wyxpmzyfxndx-aarch64-unknown-linux-gnu-binutils-2.46
  /nix/store/ls83ady3810g63dm9aid461v0d9wlyqs-aarch64-unknown-linux-gnu-binutils-wrapper-2.46
  /nix/store/8wmp3wgq815b0iln5mkncyba49c6pcds-aarch64-unknown-linux-gnu-gcc-15.2.0
  /nix/store/3q550vgnnj3rn09iwvdzazdixa2ray5a-aarch64-unknown-linux-gnu-gcc-15.2.0-lib
  /nix/store/ggl3ls1jqxbaiar3vf5qqdb3g3v2bwrb-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0
  /nix/store/viybycw3mpjfdnhmhnibp1xamzdhmlbr-bash-aarch64-unknown-linux-gnu-5.3p9
  /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2
  /nix/store/aw2lqjfcs0n3b48lkjbd79gw53rq9ysl-curl-8.21.0
  /nix/store/dhl3xcn76vw11vamqa9m5zvn0f5k3x3x-f88f4a659d6ab432a57e90fe2f6191149c6b343f.patch
  /nix/store/m678y58vc2bigi4dqg097wc9gadfc8cp-glibc-aarch64-unknown-linux-gnu-2.42-67
  /nix/store/izabygpvr861chjd8l6n0pskhd2yyq6l-glibc-aarch64-unknown-linux-gnu-2.42-67-bin
  /nix/store/bzs5qwyd8gpa91gcqid5vnc8x2apzway-glibc-aarch64-unknown-linux-gnu-2.42-67-dev
  /nix/store/9ibd08p37y41lq1rvv8vfngclfbp9gbg-gnugrep-aarch64-unknown-linux-gnu-3.12
  /nix/store/cxj0y3mbjjxpbhz8kj0ka43x14w9q1k3-lzo-aarch64-unknown-linux-gnu-2.10
  /nix/store/k39mz8mkm9jsxc5kmgl14m27k1vr3i3l-lzo-aarch64-unknown-linux-gnu-2.10-dev
  /nix/store/msskm3dcasllnxdcg339w687f12szj5h-pcre2-aarch64-unknown-linux-gnu-10.46
  /nix/store/hwn7ifw4s0rp2hqvdcq2mn19c43ab1rg-rhash-1.4.6
  /nix/store/h0np4v5vnxn209kznh1jlypnjdfzip48-source
  /nix/store/xng82y87ix0dp9hzv64wjf44nff4ah4i-source
  /nix/store/xgyd2575vbn7vjb7wa7fl5w5fcf847an-stdenv-linux
  /nix/store/3787a1nqwp1n8wp9qg9k6ys8n48ri99s-which-2.25
  /nix/store/2f643hn64pzqwnqmnygpqvxaij5zqgq0-xz-aarch64-unknown-linux-gnu-5.8.3
  /nix/store/pq8a63k6j630w1rl73hx1r2c581ccii6-xz-aarch64-unknown-linux-gnu-5.8.3-bin
  /nix/store/ygfn829kf2w1vkxxb1hpwpgiawdc8wa9-xz-aarch64-unknown-linux-gnu-5.8.3-dev
  /nix/store/2gl8byslzhnb2w3x10yy3a31gh267qwq-zlib-aarch64-unknown-linux-gnu-1.3.2
  /nix/store/rnhwxzf4w7f4yh0babsylxqcw59hys60-zlib-aarch64-unknown-linux-gnu-1.3.2-dev
  /nix/store/0qwpasas0gbwas1d9sxwdnra65kgykwq-zlib-aarch64-unknown-linux-gnu-1.3.2-static
  /nix/store/hhfcq9yw5psryrlg60acpmicbqbqs5n6-zstd-aarch64-unknown-linux-gnu-1.5.7
  /nix/store/98sh3ipgjpcfa92109g94v7sdlj5hjm5-zstd-aarch64-unknown-linux-gnu-1.5.7-bin
  /nix/store/lg6a0cszhzhrb16f0xkk6p42hckjb69c-zstd-aarch64-unknown-linux-gnu-1.5.7-dev
```
