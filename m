From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Fri, 23 Jan 2026 01:39:41 +0000
Message-ID: <477789.rc2719265684@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2719265684
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,63 +90,70 @@ stdenv.mkDerivation rec {
> [...]
> +      sed -i -E 's/^[[:space:]]+(gcd_all_vss|gcd_em_test_vdd|insert_decap1|insert_decap_with_padding1)/    # \1/' src/psm/test/CMakeLists.txt
> +    fi
>    '';
> 
>    cmakeFlags = [
> -    (lib.cmakeBool "ENABLE_TESTS" true)
> +    # Disable tests on Darwin to avoid discovery timeouts during build
> +    (lib.cmakeBool "ENABLE_TESTS" (!stdenv.hostPlatform.isDarwin))

```suggestion
    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
```
So these two would always be in sync
