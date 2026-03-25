From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2026.01.19.00 -> 2026.03.16.00
Date: Wed, 25 Mar 2026 17:17:51 +0000
Message-ID: <499286.rc2989782878@nixpkgs.nixlore.dev>
In-Reply-To: <499286.patch.9c0b3f57208c@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev> <499286.patch.9c0b3f57208c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286#discussion_r2989782878
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -99,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
>  
>      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "BUILD_BENCHMARKS" withBenchmarks) # required by fizz

Probably let’s just build these unconditionally then.
