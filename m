From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix pkgsCross.riscv64.mongodb build
Date: Sun, 03 Aug 2025 13:05:18 +0000
Message-ID: <430577.rc2249968571@nixpkgs.nixlore.dev>
In-Reply-To: <430577.rc2249951411@nixpkgs.nixlore.dev>
References: <430577@nixpkgs.nixlore.dev> <430577.rc2249951411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430577#discussion_r2249968571
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
> @@ -35,7 +36,26 @@ buildMongoDB {
>      # mongodb-7_0's mozjs uses avx2 instructions
>      # https://github.com/GermanAizek/mongodb-without-avx/issues/16
>    ]
> -  ++ lib.optionals (!avxSupport) [ ./mozjs-noavx.patch ];
> +  ++ lib.optionals (!avxSupport) [ ./mozjs-noavx.patch ]
> +  ++ lib.optionals (stdenv.hostPlatform.isRiscV64) [
> +    ./mongodb-riscv.patch

https://github.com/mongodb/mongo/blob/r7.0.22/src/mongo/platform/pause.h

This file defines a `MONGO_YIELD_CORE_FOR_SMT()` macro used in [spin lock](https://github.com/mongodb/mongo/blob/r7.0.22/src/mongo/util/concurrency/spin_lock.cpp#L58).

Adding this condition noops the call (as not all riscv platform supports `ZiHintPause` extension) so that it won't throw a complication error, sacrificing some performance.
