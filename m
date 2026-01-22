From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Thu, 22 Jan 2026 17:51:58 +0000
Message-ID: <477789.rc2717985637@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2717985637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,63 +90,71 @@ stdenv.mkDerivation rec {
> [...]
> +    # Disable failing PSM tests on aarch64
> +    ${lib.optionalString stdenv.hostPlatform.isAarch64 ''
> +      if [ -f src/psm/test/CMakeLists.txt ]; then
> +        echo "Patching PSM tests for aarch64..."
> +        sed -i -E 's/^[[:space:]]+(gcd_all_vss|gcd_em_test_vdd|insert_decap1|insert_decap_with_padding1)/    # \1/' src/psm/test/CMakeLists.txt
> +      fi
> +    ''}
>    '';

```suggestion
   sed -e '37i #include <cstdint>' -i src/gpl/src/routeBase.h
 ''
 # Disable failing PSM tests on aarch64
  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
      if [ -f src/psm/test/CMakeLists.txt ]; then
        echo "Patching PSM tests for aarch64..."
        sed -i -E 's/^[[:space:]]+(gcd_all_vss|gcd_em_test_vdd|insert_decap1|insert_decap_with_padding1)/    # \1/' src/psm/test/CMakeLists.txt
      fi
  '';
```
nit
