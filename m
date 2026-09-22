From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: build as x86_64-v1
Date: Tue, 22 Sep 2026 00:14:41 +0000
Message-ID: <565298.rc4067488809@nixpkgs.nixlore.dev>
In-Reply-To: <565298.rc4060944368@nixpkgs.nixlore.dev>
References: <565298@nixpkgs.nixlore.dev> <565298.rc4060944368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565298#discussion_r4067488809
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -192,6 +192,7 @@ llvmStdenv.mkDerivation (finalAttrs: {
>      "-DENABLE_XRAY=OFF"
>      "-DCOMPILER_CACHE=disabled"
>    ]
> +  ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) "-DX86_ARCH_LEVEL=1"

From what I know, the current nixpkgs consensus is to target x86_64-v1: https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924
