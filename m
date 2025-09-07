From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 01:52:12 +0000
Message-ID: <432526.rc2328438521@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328438521
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    # Fix missing iomanip includes more carefully
> +    for file in src/*_TEST.cc; do
> +      if grep -q "std::setprecision" "$file" && ! grep -q "#include <iomanip>" "$file"; then
> +        sed -i '1i#include <iomanip>' "$file"
> +      fi
> +    done
> +  ''
> +  + lib.optionalString withPython ''

Shouldn't this be run regardless of whether python is used?
