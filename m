From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdelta: 3.1.0 -> 3.2.2
Date: Sun, 08 Nov 2026 21:26:42 +0000
Message-ID: <585119.c6727346808@nixpkgs.nixlore.dev>
In-Reply-To: <585119@nixpkgs.nixlore.dev>
References: <585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585119#issuecomment-6727346808
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oxyromon` is not related to this bump, it was already failing on hydra before this change (https://hydra.nixos.org/build/352439520). it's caused by #537108 (cargoSetupHook now forces system libs), so zstd-sys can't find libzstd through pkg-config during the cargo build, and once zstd was added aws-lc-sys and libsqlite3-sys failed the same way. xdelta is only part of its runtime wrapper deps, so it shouldn't be affected. the fix is in #585170, it builds fine there
