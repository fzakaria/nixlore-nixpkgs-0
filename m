From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: disable SIMD on riscv64
Date: Sat, 19 Sep 2026 05:51:51 +0000
Message-ID: <560518.rc4052388625@nixpkgs.nixlore.dev>
In-Reply-To: <560518.rc3952915859@nixpkgs.nixlore.dev>
References: <560518@nixpkgs.nixlore.dev> <560518.rc3952915859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560518#discussion_r4052388625
X-GitHub-Login: Mic92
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

Looks like the default is `auto` not bool and it would break if On was set on arm64. So keeping as is.
