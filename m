From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Thu, 01 Oct 2026 03:58:22 +0000
Message-ID: <566767.c5924443277@nixpkgs.nixlore.dev>
In-Reply-To: <566767@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#issuecomment-5924443277
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the t440p, but it fails for @JohnAZoidberg's marigold, sakura and sunflower with the same error:

Strange, I don't have any issues.

```
nix-shell -I nixpkgs=../nixpkgs -p coreboot-toolchain.i386 coreboot-toolchain.x64 util-linux openssl.dev libarchive.dev python3 pkg-config gitMinimal imagemagick --pure
export NIX_HARDENING_ENABLE=""
make clean
rm .config
touch .config
./util/scripts/config --enable VENDOR_FRAMEWORK
./util/scripts/config --enable BOARD_FRAMEWORK_SAKURA
./util/scripts/config --enable PAYLOAD_EDK2
make olddefconfig
make -j$(nproc)
```

works without issues when i have this pr checked out in nixpkgs.
