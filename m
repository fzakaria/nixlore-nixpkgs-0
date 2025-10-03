From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] symengine: modernize; fix downstream build with cmake v4
Date: Fri, 03 Oct 2025 23:50:49 +0000
Message-ID: <447644.rc2403588700@nixpkgs.nixlore.dev>
In-Reply-To: <447644.patch.8fc576329f9b@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev> <447644.patch.8fc576329f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644#discussion_r2403588700
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
> @@ -31,28 +49,22 @@ stdenv.mkDerivation rec {
> [...]
> -  ++ lib.optionals withShared [
> -    "-DBUILD_SHARED_LIBS=ON"
> +    (lib.cmakeBool "WITH_FLINT" true)
> +    (lib.cmakeFeature "INTEGER_CLASS" "flint")
> +    (lib.cmakeBool "WITH_SYMENGINE_THREAD_SAFE" true)
> +    (lib.cmakeBool "WITH_MPC" true)
> +    (lib.cmakeBool "BUILD_FOR_DISTRIBUTION" true)
> +    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)

So tests are now building on aarch64-darwin?
