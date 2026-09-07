From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: disable SIMD on riscv64
Date: Mon, 07 Sep 2026 22:32:39 +0000
Message-ID: <560518.rc3952915859@nixpkgs.nixlore.dev>
In-Reply-To: <560518.patch.00df6df918cc@nixpkgs.nixlore.dev>
References: <560518@nixpkgs.nixlore.dev> <560518.patch.00df6df918cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560518#discussion_r3952915859
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -85,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "FLB_RELEASE" true)
>      (lib.cmakeBool "FLB_PREFER_SYSTEM_LIBS" true)
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    # Auto would raise the baseline to rv64gcv_zba
> +    (lib.cmakeFeature "FLB_SIMD" "Off")

I wonder if this should use `lib.cmakeBool`?
