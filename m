From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: Enable simde when avaliable, simplify option handling
Date: Thu, 19 Nov 2026 01:40:25 +0000
Message-ID: <589746.rc4623268028@nixpkgs.nixlore.dev>
In-Reply-To: <589746.rc4623071534@nixpkgs.nixlore.dev>
References: <589746@nixpkgs.nixlore.dev> <589746.rc4623071534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589746#discussion_r4623268028
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
> @@ -59,38 +66,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.cmakeBool "BUILD_STATIC_LIBS" (!enableShared))
> +      # On linux we will always build avx2 into the fat runtime.
> +      (lib.cmakeBool "BUILD_AVX2" (avx2Support || isx86Linux))
> +      (lib.cmakeBool "BUILD_AVX512" (avx512Support || isx86Linux))
> +      (lib.cmakeBool "BUILD_AVX512VBMI" (avx512Support || isx86Linux))
> +      # SIMD-everywhere supports SVE (mostly), but not SVE2
> +      # SVE is not natively supported on Apple silicon.
> +      (lib.cmakeBool "BUILD_SVE" (isArmLinux || enableSimde))

Wait... Does it select the x86 implementation (translated through simde), when SIMDE_BACKEND is true —regardless of architecture? https://github.com/VectorCamp/vectorscan/blob/179bedf1c9b171bdb95f870c1f846831fa4d0be0/CMakeLists.txt#L455

I'll try to understand vectorscan's cmake logic some other day...
