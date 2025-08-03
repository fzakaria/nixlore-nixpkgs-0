From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix pkgsCross.riscv64.mongodb build
Date: Sun, 03 Aug 2025 12:17:14 +0000
Message-ID: <430577.rc2249951411@nixpkgs.nixlore.dev>
In-Reply-To: <430577.patch.dc0f4cb25f54@nixpkgs.nixlore.dev>
References: <430577@nixpkgs.nixlore.dev> <430577.patch.dc0f4cb25f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430577#discussion_r2249951411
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

I would like to see some explanation of this patch here
