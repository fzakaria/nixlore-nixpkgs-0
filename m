From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ast-grep-py: init at 0.39.1
Date: Thu, 31 Jul 2025 02:13:46 +0000
Message-ID: <429708.rc2244198695@nixpkgs.nixlore.dev>
In-Reply-To: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev> <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708#discussion_r2244198695
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    buildAndTestSubdir = "crates/pyo3";
> +
> +    cargoDeps = rustPlatform.fetchCargoVendor {
> +      inherit (finalAttrs) pname version src;
> +      hash = "sha256-5SDGkOeByG8SUQJH/89TLuEJeKcu9lu/ZKbudwCAM0o=";
> +    };
> +
> +    nativeBuildInputs = attrValues {

I saw you're using `attrValues` and `inherit` rather than `with rustPlatform; [ cargoSetupHook maturinBuildHook ]`, which seems a bit unusual. Unless there's a reason for this, it might be better to stick with the common pattern.
