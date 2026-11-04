From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: elaborate the bare-metal Rust target platform
Date: Wed, 04 Nov 2026 16:08:15 +0000
Message-ID: <582820.c6635574840@nixpkgs.nixlore.dev>
In-Reply-To: <582820@nixpkgs.nixlore.dev>
References: <582820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582820#issuecomment-6635574840
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will look in a few days, quite busy right now with uni.

No worries.

> One thought, do we know if the arm-embedded target is softfloat?

It isn't. `pkgsCross.aarch64-embedded` uses the hard-float Rust target.

```console
$ nix-instantiate --eval -A pkgsCross.aarch64-embedded.stdenv.targetPlatform.rust.rustcTarget
"aarch64-unknown-none"
```

and rustc enables NEON/FP for that target:

```console
$ rustc --print cfg --target aarch64-unknown-none | rg 'target_feature|target_abi'
target_abi=""
target_feature="neon"

$ rustc --print cfg --target aarch64-unknown-none-softfloat | rg 'target_feature|target_abi'
target_abi="softfloat"
```

The 32-bit `arm-embedded` is `arm-unknown-none-eabi`, which **is** soft-float, but obviously m1n1 can't use a 32-bit ARM target.

IDK, I think that the `lib.systems.elaborate` call with `rust.rustcTarget = "…-unknown-none-softfloat"` might be the right or just pragmatic thing to do instead of reusing `aarch64-embedded`. What do you think @RossSmyth?
