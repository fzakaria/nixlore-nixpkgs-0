From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 13:06:34 +0000
Message-ID: <481916.rc2708278674@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.c49b24748421@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.c49b24748421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708278674
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -39,10 +39,14 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  patches =
> +    lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      # fix architecture checks in build.rs to fix build for riscv
> +      ./cross-arch-compat.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      ./darwin-memory-threshold.patch

Please include a comment explaining why we need this patch and what it does.
