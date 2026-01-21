From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 14:45:28 +0000
Message-ID: <477789.rc2712897888@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2712897888
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,54 +94,61 @@ stdenv.mkDerivation rec {
> [...]
> +        echo "Patching PSM tests for aarch64..."
> +        sed -i -E 's/^[[:space:]]+(gcd_all_vss|gcd_em_test_vdd|insert_decap1|insert_decap_with_padding1)/    # \1/' src/psm/test/CMakeLists.txt
> +      fi
> +    ''}
> +
> +    # Force Boost version compatibility
> +    find . -name "CMakeLists.txt" -exec sed -i 's/1.89.0/1.87.0/g' {} +
> +    find . -name "CMakeLists.txt" -exec sed -i 's/Boost 1.89/Boost 1.87/g' {} +

Would you be able to use `substituteInPlace` here?
