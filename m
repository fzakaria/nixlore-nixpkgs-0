From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: add rocm support
Date: Tue, 01 Sep 2026 13:57:25 +0000
Message-ID: <558804.rc3904846630@nixpkgs.nixlore.dev>
In-Reply-To: <558804.patch.9ecb8c7e6d61@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev> <558804.patch.9ecb8c7e6d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804#discussion_r3904846630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -129,12 +143,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
>      (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
>      # The flag --without-ofi-libdir is not supported from some reason, so we
>      # don't use lib.withFeatureAs
>    ]
> -  ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ];
> +  ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ]
> +  ++ lib.optionals rocmSupport [ "--with-rocm-libdir=${lib.getLib rocmPackages.clr}/lib" ];

Diff can be minimized a bit here if you'd add `rocmSupport` line before `fabricSupport` line.
