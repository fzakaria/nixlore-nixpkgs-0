From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix pkgsCross.riscv64.mongodb build
Date: Sun, 03 Aug 2025 13:20:22 +0000
Message-ID: <430577.rc2249973764@nixpkgs.nixlore.dev>
In-Reply-To: <430577.rc2249951411@nixpkgs.nixlore.dev>
References: <430577@nixpkgs.nixlore.dev> <430577.rc2249951411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430577#discussion_r2249973764
X-GitHub-Login: Aleksanaa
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

Thanks, please add some explanation to the comment near it
