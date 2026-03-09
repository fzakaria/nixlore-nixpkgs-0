From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: use boost186 to fix build error
Date: Mon, 09 Mar 2026 19:07:53 +0000
Message-ID: <496871.rc2907399338@nixpkgs.nixlore.dev>
In-Reply-To: <496871.rc2898855156@nixpkgs.nixlore.dev>
References: <496871@nixpkgs.nixlore.dev> <496871.rc2898855156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496871#discussion_r2907399338
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctag/package.nix b/pkgs/by-name/cc/cctag/package.nix
> @@ -26,18 +26,18 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "CCTAG_WITH_CUDA" false)
>  
> -    "-DCCTAG_ENABLE_SIMD_AVX2=${if avx2Support then "ON" else "OFF"}"
> +    (lib.cmakeBool "CCTAG_ENABLE_SIMD_AVX2" avx2Support)
>  
> -    "-DCCTAG_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
> -    "-DCCTAG_BUILD_APPS=OFF"
> +    (lib.cmakeBool "CCTAG_BUILD_TESTS" finalAttrs.doCheck)

Thanks, I applied this - I've seen this pattern in lots of places but haven't found any rationale so far. Would you mind explaining why this is the preferred version?
