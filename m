From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sat, 09 Aug 2025 18:43:17 +0000
Message-ID: <432323.rc2264916997@nixpkgs.nixlore.dev>
In-Reply-To: <432323.patch.784852621a62@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev> <432323.patch.784852621a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#discussion_r2264916997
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

Should this be `!clangStdenv.hostPlatform.isGnu`? What's right for non-Linux systems?
