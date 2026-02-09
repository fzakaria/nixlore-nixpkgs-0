From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 17:45:21 +0000
Message-ID: <487363.rc2783795309@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2783795309
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -111,10 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
> -    # Disable tests on Darwin to avoid discovery timeouts during build
>      (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
>      (lib.cmakeBool "USE_SYSTEM_BOOST" true)
> -    (lib.cmakeBool "USE_SYSTEM_ABC" false)
> +    (lib.cmakeBool "USE_SYSTEM_ABC" true)
> +    (lib.cmakeFeature "ABC_INCLUDE_DIR" "${abc-verifier}/include")
> +    (lib.cmakeFeature "ABC_LIBRARY" "${abc-verifier}/lib/libabc.a")

```suggestion
    (lib.cmakeFeature "ABC_INCLUDE_DIR" "${lib.getInclude abc-verifier}/include")
    (lib.cmakeFeature "ABC_LIBRARY" "${lib.getLib abc-verifier}/lib/libabc.a")
```
If `lib.getInclude` returns an error, use `lib.getDev`.
