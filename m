From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: build as x86_64-v1
Date: Mon, 21 Sep 2026 09:46:39 +0000
Message-ID: <565298.rc4060944368@nixpkgs.nixlore.dev>
In-Reply-To: <565298.patch.f524e06f7673@nixpkgs.nixlore.dev>
References: <565298@nixpkgs.nixlore.dev> <565298.patch.f524e06f7673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565298#discussion_r4060944368
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -192,6 +192,7 @@ llvmStdenv.mkDerivation (finalAttrs: {
>      "-DENABLE_XRAY=OFF"
>      "-DCOMPILER_CACHE=disabled"
>    ]
> +  ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) "-DX86_ARCH_LEVEL=1"

Setting this parameter disables runtime dispatching as well, and locks everyone to the lowest level of x86_64.
I propose to set it at least to `2` now, and I'll check with upstream if we can add more runtime dispatching.
