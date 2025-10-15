From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.islpy: build with isl_0_27; remove unused imath
Date: Wed, 15 Oct 2025 20:26:55 +0000
Message-ID: <450365.rc2433848589@nixpkgs.nixlore.dev>
In-Reply-To: <450365.patch.1e4e0e103bf7@nixpkgs.nixlore.dev>
References: <450365@nixpkgs.nixlore.dev> <450365.patch.1e4e0e103bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450365#discussion_r2433848589
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
> @@ -41,18 +40,16 @@ buildPythonPackage rec {
> [...]
> -    "-DUSE_SHIPPED_ISL=OFF"
> -    "-DUSE_SHIPPED_IMATH=OFF"
> -    "-DUSE_BARVINOK=OFF"
> -    "-DISL_INC_DIRS:LIST='${lib.getDev isl}/include'"
> -    "-DISL_LIB_DIRS:LIST='${lib.getLib isl}/lib'"
> +    (lib.cmakeBool "USE_SHIPPED_ISL" false)
> +    (lib.cmakeBool "USE_BARVINOK" false)
> +    (lib.cmakeFeature "ISL_INC_DIRS" "${lib.getDev isl}/include")

```suggestion
    (lib.cmakeOptionType "list" "ISL_INC_DIRS" "${lib.getDev isl}/include")
```
