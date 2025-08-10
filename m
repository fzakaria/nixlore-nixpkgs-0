From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 08:05:04 +0000
Message-ID: <432323.rc2265167273@nixpkgs.nixlore.dev>
In-Reply-To: <432323.rc2264916997@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev> <432323.rc2264916997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#discussion_r2265167273
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
> @@ -40,12 +43,16 @@ clangStdenv.mkDerivation rec {
> [...]
> +  ];
>    propagatedBuildInputs = [
>      openssl
>      zlib
>    ]
> -  ++ lib.optional (clangStdenv.cc.isClang && clangStdenv.hostPlatform.isStatic) empty-libgcc_eh;
> +  ++ lib.optional (clangStdenv.cc.isClang && clangStdenv.hostPlatform.isStatic) empty-libgcc_eh
> +  ++ lib.optional clangStdenv.hostPlatform.isMusl libucontext;

Well, Apple isn't the only other platform, but it does look like basically everything that isn't musl has ucontext.h, so I guess this is fine.
